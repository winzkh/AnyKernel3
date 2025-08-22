# shellcheck disable=SC2148
### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers & GitHub @ Xiaomichael

### AnyKernel setup
# global properties
# shellcheck disable=SC2289
properties() { '
kernel.string=Oplus Kernel 6.1.115-android14 for Android 15(ColorOS/Realme) mt6989 devices(included D9300/D9300++/D9400e Soc)
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=
device.name2=
device.name3=
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties

### AnyKernel install
## boot shell variables
# shellcheck disable=SC2034
block=boot
# shellcheck disable=SC2034
is_slot_device=auto
# shellcheck disable=SC2034
ramdisk_compression=auto
# shellcheck disable=SC2034
patch_vbmeta_flag=auto
# shellcheck disable=SC2034
no_magisk_check=1

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
# shellcheck disable=SC1091
. tools/ak3-core.sh

kernel_version=$(cat /proc/version | awk -F '-' '{print $1}' | awk '{print $3}')
case $kernel_version in
    5.1*) ksu_supported=true ;;
    6.1*) ksu_supported=true ;;
    6.6*) ksu_supported=true ;;
    *) ksu_supported=false ;;
esac

ui_print "builder: github@winzkh"
ui_print " " "  -> ksu_supported: $ksu_supported"
$ksu_supported || abort "  -> Non-GKI device, abort."

# boot install
# shellcheck disable=SC2166
if [ -L "/dev/block/bootdevice/by-name/init_boot_a" -o -L "/dev/block/by-name/init_boot_a" ]; then
    split_boot # for devices with init_boot ramdisk
    flash_boot # for devices with init_boot ramdisk
else
    dump_boot # use split_boot to skip ramdisk unpack, e.g. for devices with init_boot ramdisk
    write_boot # use flash_boot to skip ramdisk repack, e.g. for devices with init_boot ramdisk
fi
## end boot install