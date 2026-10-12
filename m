From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/61] nixos: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:06:07 +0000
Message-ID: <573038.patch.316b009d0df3@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/316b009d0df35ec771286b74cfe94a794b8ee8d0
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/system/boot/stage-1-init.sh     | 678 ------------------
 nixos/modules/system/boot/stage-1.nix         | 536 +-------------
 nixos/modules/system/boot/systemd/initrd.nix  | 137 ++--
 4 files changed, 70 insertions(+), 1283 deletions(-)
 delete mode 100644 nixos/modules/system/boot/stage-1-init.sh

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3bdf71917df5..1a935cccd758 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -283,6 +283,8 @@
   - Completed Actions runs are now deleted per default after 400 days.
     `services.gitea.settings.actions.RUN_RETENTION_DAYS` can be set to customize this.
 
+- Scripted stage 1 has been removed. See the [26.05 release notes](#stage-1-26.05) for details.
+
 - `ensure-printers.service` has been replaced with an `ExecStartPost` hook in `cups.service`. If you have made any manual modifications to this unit, you should move the modifications to `cups.service` instead.
 
 - `services.adguardhome` no longer supports `settings.schema_version` values below 23.
diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
deleted file mode 100644
index cc0894593c30..000000000000
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ /dev/null
@@ -1,678 +0,0 @@
-#! @shell@
-
-targetRoot=/mnt-root
-console=tty1
-verbose="@verbose@"
-
-info() {
-    if [[ -n "$verbose" ]]; then
-        echo "$@"
-    fi
-}
-
-extraUtils="@extraUtils@"
-export LD_LIBRARY_PATH=@extraUtils@/lib
-export PATH=@extraUtils@/bin
-ln -s @extraUtils@/bin /bin
-# hardcoded in util-linux's mount helper search path `/run/wrappers/bin:/run/current-system/sw/bin:/sbin`
-ln -s @extraUtils@/bin /sbin
-
-# Copy the secrets to their needed location
-if [ -d "@extraUtils@/secrets" ]; then
-    for secret in $(cd "@extraUtils@/secrets"; find . -type f); do
-        mkdir -p $(dirname "/$secret")
-        ln -s "@extraUtils@/secrets/$secret" "$secret"
-    done
-fi
-
-# Stop LVM complaining about fd3
-export LVM_SUPPRESS_FD_WARNINGS=true
-
-fail() {
-    if [ -n "$panicOnFail" ]; then exit 1; fi
-
-    @preFailCommands@
-
-    # If starting stage 2 failed, allow the user to repair the problem
-    # in an interactive shell.
-    cat <<EOF
-
-An error occurred in stage 1 of the boot process, which must mount the
-root filesystem on \`$targetRoot' and then start stage 2.  Press one
-of the following keys:
-
-EOF
-    if [ -n "$allowShell" ]; then cat <<EOF
-  i) to launch an interactive shell
-  f) to start an interactive shell having pid 1 (needed if you want to
-     start stage 2's init manually)
-EOF
-    fi
-    cat <<EOF
-  r) to reboot immediately
-  *) to ignore the error and continue
-EOF
-
-    read -n 1 reply
-
-    if [ -n "$allowShell" -a "$reply" = f ]; then
-        exec setsid @shell@ -c "exec @shell@ < /dev/$console >/dev/$console 2>/dev/$console"
-    elif [ -n "$allowShell" -a "$reply" = i ]; then
-        echo "Starting interactive shell..."
-        setsid @shell@ -c "exec @shell@ < /dev/$console >/dev/$console 2>/dev/$console" || fail
-    elif [ "$reply" = r ]; then
-        echo "Rebooting..."
-        reboot -f
-    else
-        info "Continuing..."
-    fi
-}
-
-trap 'fail' 0
-
-
-# Print a greeting.
-info
-info "[1;32m@stage1Greeting@[0m"
-info
-
-# Make several required directories.
-mkdir -p /etc/udev
-touch /etc/fstab # to shut up mount
-ln -s /proc/mounts /etc/mtab # to shut up mke2fs
-touch /etc/udev/hwdb.bin # to shut up udev
-touch /etc/initrd-release
-
-# Function for waiting for device(s) to appear.
-waitDevice() {
-    local device="$1"
-    # Split device string using ':' as a delimiter, bcachefs uses
-    # this for multi-device filesystems, i.e. /dev/sda1:/dev/sda2:/dev/sda3
-    local IFS
-
-    # bcachefs is the only known use for this at the moment
-    # Preferably, the 'UUID=' syntax should be enforced, but
-    # this is kept for compatibility reasons
-    if [ "$fsType" = bcachefs ]; then IFS=':'; fi
-
-    # USB storage devices tend to appear with some delay.  It would be
-    # great if we had a way to synchronously wait for them, but
-    # alas...  So just wait for a few seconds for the device to
-    # appear.
-    for dev in $device; do
-        if test ! -e $dev; then
-            echo -n "waiting for device $dev to appear..."
-            try=20
-            while [ $try -gt 0 ]; do
-                sleep 1
-                # also re-try lvm activation now that new block devices might have appeared
-                lvm vgchange -ay
-                # and tell udev to create nodes for the new LVs
-                udevadm trigger --action=add
-                if test -e $dev; then break; fi
-                echo -n "."
-                try=$((try - 1))
-            done
-            echo
-            [ $try -ne 0 ]
-        fi
-    done
-}
-
-# Create the mount point if required.
-makeMountPoint() {
-    local device="$1"
-    local mountPoint="$2"
-    local options="$3"
-
-    local IFS=,
-
-    # If we're bind mounting a file, the mount point should also be a file.
-    if ! [ -d "$device" ]; then
-        for opt in $options; do
-            if [ "$opt" = bind ] || [ "$opt" = rbind ]; then
-                mkdir -p "$(dirname "/mnt-root$mountPoint")"
-                touch "/mnt-root$mountPoint"
-                return
-            fi
-        done
-    fi
-
-    mkdir -m 0755 -p "/mnt-root$mountPoint"
-}
-
-# Mount special file systems.
-specialMount() {
-  local device="$1"
-  local mountPoint="$2"
-  local options="$3"
-  local fsType="$4"
-
-  mkdir -m 0755 -p "$mountPoint"
-  mount -n -t "$fsType" -o "$options" "$device" "$mountPoint"
-}
-source @earlyMountScript@
-
-# Copy initrd secrets from /.initrd-secrets to their actual destinations
-if [ -d "/.initrd-secrets" ]; then
-    #
-    # Secrets are named by their full destination pathname and stored
-    # under /.initrd-secrets/
-    #
-    for secret in $(cd "/.initrd-secrets"; find . -type f); do
-        mkdir -p $(dirname "/$secret")
-        cp "/.initrd-secrets/$secret" "$secret"
-    done
-fi
-
-# Log the script output to /dev/kmsg or /run/log/stage-1-init.log.
-mkdir -p /tmp
-mkfifo /tmp/stage-1-init.log.fifo
-logOutFd=8 && logErrFd=9
-eval "exec $logOutFd>&1 $logErrFd>&2"
-if test -w /dev/kmsg; then
-    tee -i < /tmp/stage-1-init.log.fifo /proc/self/fd/"$logOutFd" | while read -r line; do
-        if test -n "$line"; then
-            echo "<7>stage-1-init: [$(date)] $line" > /dev/kmsg
-        fi
-    done &
-else
-    mkdir -p /run/log
-    tee -i < /tmp/stage-1-init.log.fifo /run/log/stage-1-init.log &
-fi
-exec > /tmp/stage-1-init.log.fifo 2>&1
-
-
-# Process the kernel command line.
-export stage2Init=/init
-for o in $(cat /proc/cmdline); do
-    case $o in
-        console=*)
-            set -- $(IFS==; echo $o)
-            params=$2
-            set -- $(IFS=,; echo $params)
-            console=$1
-            ;;
-        init=*)
-            set -- $(IFS==; echo $o)
-            stage2Init=$2
-            ;;
-        boot.persistence=*)
-            set -- $(IFS==; echo $o)
-            persistence=$2
-            ;;
-        boot.persistence.opt=*)
-            set -- $(IFS==; echo $o)
-            persistence_opt=$2
-            ;;
-        boot.trace|debugtrace)
-            # Show each command.
-            set -x
-            ;;
-        boot.shell_on_fail)
-            allowShell=1
-            ;;
-        boot.debug1|debug1) # stop right away
-            allowShell=1
-            fail
-            ;;
-        boot.debug1devices) # stop after loading modules and creating device nodes
-            allowShell=1
-            debug1devices=1
-            ;;
-        boot.debug1mounts) # stop after mounting file systems
-            allowShell=1
-            debug1mounts=1
-            ;;
-        boot.panic_on_fail|stage1panic=1)
-            panicOnFail=1
-            ;;
-        root=*)
-            # If a root device is specified on the kernel command
-            # line, make it available through the symlink /dev/root.
-            # Recognise LABEL= and UUID= to support UNetbootin.
-            set -- $(IFS==; echo $o)
-            if [ $2 = "LABEL" ]; then
-                root="/dev/disk/by-label/$3"
-            elif [ $2 = "UUID" ]; then
-                root="/dev/disk/by-uuid/$3"
-            else
-                root=$2
-            fi
-            ln -s "$root" /dev/root
-            ;;
-        copytoram)
-            copytoram=1
-            ;;
-        findiso=*)
-            # if an iso name is supplied, try to find the device where
-            # the iso resides on
-            set -- $(IFS==; echo $o)
-            isoPath=$2
-            ;;
-    esac
-done
-
-# Set hostid before modules are loaded.
-# This is needed by the spl/zfs modules.
-@setHostId@
-
-# Load the required kernel modules.
-echo @extraUtils@/bin/modprobe > /proc/sys/kernel/modprobe
-for i in @kernelModules@; do
-    info "loading module $(basename $i)..."
-    modprobe $i
-done
-
-
-# Create device nodes in /dev.
-@preDeviceCommands@
-info "running udev..."
-ln -sfn /proc/self/fd /dev/fd
-ln -sfn /proc/self/fd/0 /dev/stdin
-ln -sfn /proc/self/fd/1 /dev/stdout
-ln -sfn /proc/self/fd/2 /dev/stderr
-mkdir -p /etc/systemd
-ln -sfn @linkUnits@ /etc/systemd/network
-mkdir -p /etc/udev
-ln -sfn @udevRules@ /etc/udev/rules.d
-mkdir -p /dev/.mdadm
-systemd-udevd --daemon
-udevadm trigger --action=add
-udevadm settle
-
-
-# XXX: Use case usb->lvm will still fail, usb->luks->lvm is covered
-@preLVMCommands@
-
-info "starting device mapper and LVM..."
-lvm vgchange -ay
-
-if test -n "$debug1devices"; then fail; fi
-
-
-@postDeviceCommands@
-
-
-# Check the specified file system, if appropriate.
-checkFS() {
-    local device="$1"
-    local fsType="$2"
-
-    # Only check block devices.
-    if [ ! -b "$device" ]; then return 0; fi
-
-    # Don't check ROM filesystems.
-    if [ "$fsType" = iso9660 -o "$fsType" = udf ]; then return 0; fi
-
-    # Don't check resilient COWs as they validate the fs structures at mount time
-    if [ "$fsType" = btrfs -o "$fsType" = zfs -o "$fsType" = bcachefs ]; then return 0; fi
-
-    # Skip fsck for apfs as the fsck utility does not support repairing the filesystem (no -a option)
-    if [ "$fsType" = apfs ]; then return 0; fi
-
-    # Skip fsck for nilfs2 - not needed by design and no fsck tool for this filesystem.
-    if [ "$fsType" = nilfs2 ]; then return 0; fi
-
-    # Skip fsck for inherently readonly filesystems.
-    if [ "$fsType" = squashfs ]; then return 0; fi
-
-    # Skip fsck.erofs because it is still experimental.
-    if [ "$fsType" = erofs ]; then return 0; fi
-
-    # If we couldn't figure out the FS type, then skip fsck.
-    if [ "$fsType" = auto ]; then
-        echo 'cannot check filesystem with type "auto"!'
-        return 0
-    fi
-
-    # Device might be already mounted manually
-    # e.g. NBD-device or the host filesystem of the file which contains encrypted root fs
-    if mount | grep -q "^$device on "; then
-        echo "skip checking already mounted $device"
-        return 0
-    fi
-
-    # Optionally, skip fsck on journaling filesystems.  This option is
-    # a hack - it's mostly because e2fsck on ext3 takes much longer to
-    # recover the journal than the ext3 implementation in the kernel
-    # does (minutes versus seconds).
-    if test -z "@checkJournalingFS@" -a \
-        \( "$fsType" = ext3 -o "$fsType" = ext4 -o "$fsType" = reiserfs \
-        -o "$fsType" = xfs -o "$fsType" = jfs -o "$fsType" = f2fs \)
-    then
-        return 0
-    fi
-
-    echo "checking $device..."
-
-    fsck -V -a "$device"
-    fsckResult=$?
-
-    if test $(($fsckResult | 2)) = $fsckResult; then
-        echo "fsck finished, rebooting..."
-        sleep 3
-        reboot -f
-    fi
-
-    if test $(($fsckResult | 4)) = $fsckResult; then
-        echo "$device has unrepaired errors, please fix them manually."
-        fail
-    fi
-
-    if test $fsckResult -ge 8; then
-        echo "fsck on $device failed."
-        fail
-    fi
-
-    return 0
-}
-
-escapeFstab() {
-    local original="$1"
-
-    # Replace space
-    local escaped="${original// /\\040}"
-    # Replace tab
-    echo "${escaped//$'\t'/\\011}"
-}
-
-# Function for mounting a file system.
-mountFS() {
-    local device="$1"
-    local mountPoint="$2"
-    local options="$3"
-    local fsType="$4"
-
-    if [ "$fsType" = auto ]; then
-        fsType=$(blkid -o value -s TYPE "$device")
-        if [ -z "$fsType" ]; then fsType=auto; fi
-    fi
-
-    # Filter out x- options, which busybox doesn't do yet.
-    local optionsFiltered="$(IFS=,; for i in $options; do if [ "${i:0:2}" != "x-" ]; then echo -n $i,; fi; done)"
-    # Prefix (lower|upper|work)dir with /mnt-root (overlayfs)
-    local optionsPrefixed="$( echo "${optionsFiltered%,}" | sed -E 's#\<(lowerdir|upperdir|workdir)=#\1=/mnt-root#g' )"
-
-    echo "$device /mnt-root$mountPoint $fsType $optionsPrefixed" >> /etc/fstab
-
-    checkFS "$device" "$fsType"
-
-    # Create backing directories for overlayfs
-    if [ "$fsType" = overlay ]; then
-        for i in upper work; do
-             dir="$( echo "$optionsPrefixed" | grep -o "${i}dir=[^,]*" )"
-             mkdir -m 0700 -p "${dir##*=}"
-        done
-    fi
-
-    info "mounting $device on $mountPoint..."
-
-    makeMountPoint "$device" "$mountPoint" "$optionsPrefixed"
-
-    # For ZFS and CIFS mounts, retry a few times before giving up.
-    # We do this for ZFS as a workaround for issue NixOS/nixpkgs#25383.
-    local n=0
-    while true; do
-        mount "/mnt-root$mountPoint" && break
-        if [ \( "$fsType" != cifs -a "$fsType" != zfs \) -o "$n" -ge 10 ]; then fail; break; fi
-        echo "retrying..."
-        sleep 1
-        n=$((n + 1))
-    done
-
-    # For bind mounts, busybox has a tendency to ignore options, which can be a
-    # security issue (e.g. "nosuid"). Remounting the partition seems to fix the
-    # issue. This should only be done for bind and rbind mountpoints because other
-    # filesystems may have limitations or may not support remount.
-    local IFS=,
-    for opt in $options; do
-        if [[ "$opt" = bind || "$opt" = rbind ]]; then
-            mount "/mnt-root$mountPoint" -o "remount,$optionsPrefixed"
-            break
-        fi
-    done
-    unset IFS
-
-    [ "$mountPoint" == "/" ] &&
-        [ -f "/mnt-root/etc/NIXOS_LUSTRATE" ] &&
-        lustrateRoot "/mnt-root"
-
-    true
-}
-
-lustrateRoot () {
-    local root="$1"
-
-    echo
-    echo -e "\e[1;33m<<< @distroName@ is now lustrating the root filesystem (cruft goes to /old-root) >>>\e[0m"
-    echo
-
-    mkdir -m 0755 -p "$root/old-root.tmp"
-
-    echo
-    echo "Moving impurities out of the way:"
-    for d in "$root"/*
-    do
-        [ "$d" == "$root/nix"          ] && continue
-        [ "$d" == "$root/boot"         ] && continue # Don't render the system unbootable
-        [ "$d" == "$root/old-root.tmp" ] && continue
-
-        mv -v "$d" "$root/old-root.tmp"
-    done
-
-    # Use .tmp to make sure subsequent invocations don't clash
-    mv -v "$root/old-root.tmp" "$root/old-root"
-
-    mkdir -m 0755 -p "$root/etc"
-    touch "$root/etc/NIXOS"
-
-    exec 4< "$root/old-root/etc/NIXOS_LUSTRATE"
-
-    echo
-    echo "Restoring selected impurities:"
-    while read -u 4 keeper; do
-        dirname="$(dirname "$keeper")"
-        mkdir -m 0755 -p "$root/$dirname"
-        cp -av "$root/old-root/$keeper" "$root/$keeper"
-    done
-
-    exec 4>&-
-}
-
-
-
-if test -e /sys/power/resume -a -e /sys/power/disk; then
-    if test -n "@resumeDevice@" && waitDevice "@resumeDevice@"; then
-        resumeDev="@resumeDevice@"
-        resumeInfo="$(udevadm info -q property "$resumeDev" )"
-    else
-        for sd in @resumeDevices@; do
-            # Try to detect resume device. According to Ubuntu bug:
-            # https://bugs.launchpad.net/ubuntu/+source/pm-utils/+bug/923326/comments/1
-            # when there are multiple swap devices, we can't know where the hibernate
-            # image will reside. We can check all of them for swsuspend blkid.
-            if waitDevice "$sd"; then
-                resumeInfo="$(udevadm info -q property "$sd")"
-                if [ "$(echo "$resumeInfo" | sed -n 's/^ID_FS_TYPE=//p')" = "swsuspend" ]; then
-                    resumeDev="$sd"
-                    break
-                fi
-            fi
-        done
-    fi
-    if test -n "$resumeDev"; then
-        resumeMajor="$(echo "$resumeInfo" | sed -n 's/^MAJOR=//p')"
-        resumeMinor="$(echo "$resumeInfo" | sed -n 's/^MINOR=//p')"
-        echo "$resumeMajor:$resumeMinor" > /sys/power/resume 2> /dev/null || echo "failed to resume..."
-    fi
-fi
-
-@postResumeCommands@
-
-# If we have a path to an iso file, find the iso and link it to /dev/root
-if [ -n "$isoPath" ]; then
-  mkdir -p /findiso
-
-  for delay in 5 10; do
-    blkid | while read -r line; do
-      device=$(echo "$line" | sed 's/:.*//')
-      type=$(echo "$line" | sed 's/.*TYPE="\([^"]*\)".*/\1/')
-
-      mount -t "$type" "$device" /findiso
-      if [ -e "/findiso$isoPath" ]; then
-        ln -sf "/findiso$isoPath" /dev/root
-        break 2
-      else
-        umount /findiso
-      fi
-    done
-
-    sleep "$delay"
-  done
-fi
-
-# Try to find and mount the root device.
-mkdir -p $targetRoot
-
-exec 3< @fsInfo@
-
-while read -u 3 mountPoint; do
-    read -u 3 device
-    read -u 3 fsType
-    read -u 3 options
-
-    # !!! Really quick hack to support bind mounts, i.e., where the
-    # "device" should be taken relative to /mnt-root, not /.  Assume
-    # that every device that starts with / but doesn't start with /dev
-    # is a bind mount.
-    pseudoDevice=
-    case $device in
-        /dev/*)
-            ;;
-        //*)
-            # Don't touch SMB/CIFS paths.
-            pseudoDevice=1
-            ;;
-        /*)
-            device=/mnt-root$device
-            ;;
-        *)
-            # Not an absolute path; assume that it's a pseudo-device
-            # like an NFS path (e.g. "server:/path").
-            pseudoDevice=1
-            ;;
-    esac
-
-    if test -z "$pseudoDevice" && ! waitDevice "$device"; then
-        # If it doesn't appear, try to mount it anyway (and
-        # probably fail).  This is a fallback for non-device "devices"
-        # that we don't properly recognise.
-        echo "Timed out waiting for device $device, trying to mount anyway."
-    fi
-
-    # Wait once more for the udev queue to empty, just in case it's
-    # doing something with $device right now.
-    udevadm settle
-
-    # If copytoram is enabled: skip mounting the ISO and copy its content to a tmpfs.
-    if [ -n "$copytoram" ] && [ "$device" = /dev/root ] && [ "$mountPoint" = /iso ]; then
-      fsType=$(blkid -o value -s TYPE "$device")
-      fsSize=$(blockdev --getsize64 "$device" || stat -Lc '%s' "$device")
-
-      mkdir -p /tmp-iso
-      mount -t "$fsType" /dev/root /tmp-iso
-      mountFS tmpfs /iso size="$fsSize" tmpfs
-
-      echo "copying ISO contents to RAM..."
-      cp -r /tmp-iso/* /mnt-root/iso/
-
-      umount /tmp-iso
-      rmdir /tmp-iso
-      if [ -n "$isoPath" ] && [ $fsType = "iso9660" ] && mountpoint -q /findiso; then
-       umount /findiso
-      fi
-      continue
-    fi
-
-    if [ "$mountPoint" = / ] && [ "$device" = tmpfs ] && [ ! -z "$persistence" ]; then
-        echo persistence...
-        waitDevice "$persistence"
-        echo enabling persistence...
-        mountFS "$persistence" "$mountPoint" "$persistence_opt" "auto"
-        continue
-    fi
-
-    mountFS "$device" "$(escapeFstab "$mountPoint")" "$(escapeFstab "$options")" "$fsType"
-done
-
-exec 3>&-
-
-
-@postMountCommands@
-
-
-# Emit a udev rule for /dev/root to prevent systemd from complaining.
-if [ -e /mnt-root/iso ]; then
-    eval $(udevadm info --export --export-prefix=ROOT_ --device-id-of-file=/mnt-root/iso)
-else
-    eval $(udevadm info --export --export-prefix=ROOT_ --device-id-of-file=$targetRoot)
-fi
-if [ "$ROOT_MAJOR" -a "$ROOT_MINOR" -a "$ROOT_MAJOR" != 0 ]; then
-    mkdir -p /run/udev/rules.d
-    echo 'ACTION=="add|change", SUBSYSTEM=="block", ENV{MAJOR}=="'$ROOT_MAJOR'", ENV{MINOR}=="'$ROOT_MINOR'", SYMLINK+="root"' > /run/udev/rules.d/61-dev-root-link.rules
-fi
-
-
-# Stop udevd.
-udevadm control --exit
-
-# Reset the logging file descriptors.
-# Do this just before pkill, which will kill the tee process.
-exec 1>&$logOutFd 2>&$logErrFd
-eval "exec $logOutFd>&- $logErrFd>&-"
-
-# Kill any remaining processes, just to be sure we're not taking any
-# with us into stage 2. But keep storage daemons like unionfs-fuse.
-#
-# Storage daemons are distinguished by an @ in front of their command line:
-# https://www.freedesktop.org/wiki/Software/systemd/RootStorageDaemons/
-for pid in $(pgrep -v -f '^@'); do
-    # Make sure we don't kill kernel processes, see #15226 and:
-    # http://stackoverflow.com/questions/12213445/identifying-kernel-threads
-    readlink "/proc/$pid/exe" &> /dev/null || continue
-    # Try to avoid killing ourselves.
-    [ $pid -eq $$ ] && continue
-    kill -9 "$pid"
-done
-
-if test -n "$debug1mounts"; then fail; fi
-
-
-# Restore /proc/sys/kernel/modprobe to its original value.
-echo /sbin/modprobe > /proc/sys/kernel/modprobe
-
-
-# Start stage 2.  `switch_root' deletes all files in the ramfs on the
-# current root.  The path has to be valid in the chroot not outside.
-if [ ! -e "$targetRoot/$stage2Init" ]; then
-    stage2Check=${stage2Init}
-    while [ "$stage2Check" != "${stage2Check%/*}" ] && [ ! -L "$targetRoot/$stage2Check" ]; do
-        stage2Check=${stage2Check%/*}
-    done
-    if [ ! -L "$targetRoot/$stage2Check" ]; then
-        echo "stage 2 init script ($targetRoot/$stage2Init) not found"
-        fail
-    fi
-fi
-
-mkdir -m 0755 -p $targetRoot/proc $targetRoot/sys $targetRoot/dev $targetRoot/run
-
-mount --move /proc $targetRoot/proc
-mount --move /sys $targetRoot/sys
-mount --move /dev $targetRoot/dev
-mount --move /run $targetRoot/run
-
-exec env -i $(type -P switch_root) "$targetRoot" "$stage2Init"
-
-fail # should never be reached
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 62f3923d1187..0bae8f4ccd80 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -16,31 +16,21 @@ let
 
   inherit (lib)
     all
-    any
     attrValues
-    concatMap
-    concatMapStringsSep
     concatStringsSep
     filter
-    filterAttrs
     forEach
-    getBin
     hasPrefix
-    hasSuffix
     literalExpression
     literalMD
     mapAttrsToList
     mkIf
     mkMerge
     mkOption
-    optionalString
+    mkRemovedOptionModule
     types
     ;
 
-  udev = config.systemd.package;
-
-  kernel-name = config.boot.kernelPackages.kernel.name or "kernel";
-
   # Determine the set of modules that we need to mount the root FS.
   modulesClosure = pkgs.makeModulesClosure {
     rootModules = config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernelModules;
@@ -55,388 +45,6 @@ let
   # mounting `/`, like `/` on a loopback).
   fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
 
-  # A utility for enumerating the shared-library dependencies of a program
-  findLibs = pkgs.buildPackages.writeShellScriptBin "find-libs" ''
-    set -euo pipefail
-
-    declare -A seen
-    left=()
-
-    patchelf="${pkgs.buildPackages.patchelf}/bin/patchelf"
-
-    function add_needed {
-      rpath="$($patchelf --print-rpath $1)"
-      dir="$(dirname $1)"
-      for lib in $($patchelf --print-needed $1); do
-        left+=("$lib" "$rpath" "$dir")
-      done
-    }
-
-    add_needed "$1"
-
-    while [ ''${#left[@]} -ne 0 ]; do
-      next=''${left[0]}
-      rpath=''${left[1]}
-      ORIGIN=''${left[2]}
-      left=("''${left[@]:3}")
-      if [ -z ''${seen[$next]+x} ]; then
-        seen[$next]=1
-
-        # Ignore the dynamic linker which for some reason appears as a DT_NEEDED of glibc but isn't in glibc's RPATH.
-        case "$next" in
-          ld*.so.?) continue;;
-        esac
-
-        IFS=: read -ra paths <<< $rpath
-        res=
-        for path in "''${paths[@]}"; do
-          path=$(eval "echo $path")
-          if [ -f "$path/$next" ]; then
-              res="$path/$next"
-              echo "$res"
-              add_needed "$res"
-              break
-          fi
-        done
-        if [ -z "$res" ]; then
-          echo "Couldn't satisfy dependency $next" >&2
-          exit 1
-        fi
-      fi
-    done
-  '';
-
-  # Some additional utilities needed in stage 1, like mount, lvm, fsck
-  # etc.  We don't want to bring in all of those packages, so we just
-  # copy what we need.  Instead of using statically linked binaries,
-  # we just copy what we need from Glibc and use patchelf to make it
-  # work.
-  extraUtils =
-    pkgs.runCommand "extra-utils"
-      {
-        nativeBuildInputs = with pkgs.buildPackages; [
-          nukeReferences
-          bintools
-        ];
-        allowedReferences = [ "out" ]; # prevent accidents like glibc being included in the initrd
-      }
-      ''
-        set +o pipefail
-
-        mkdir -p $out/bin $out/lib
-        ln -s $out/bin $out/sbin
-
-        copy_bin_and_libs () {
-          [ -f "$out/bin/$(basename $1)" ] && rm "$out/bin/$(basename $1)"
-          cp -pdv $1 $out/bin
-        }
-
-        # Copy BusyBox.
-        for BIN in ${pkgs.busybox}/{s,}bin/*; do
-          copy_bin_and_libs $BIN
-        done
-
-        # Copy some util-linux stuff.
-        copy_bin_and_libs ${pkgs.util-linux}/sbin/blkid
-        copy_bin_and_libs ${lib.getOutput "mount" pkgs.util-linux}/bin/mount
-
-        # Copy dmsetup and lvm.
-        copy_bin_and_libs ${getBin pkgs.lvm2}/bin/dmsetup
-        copy_bin_and_libs ${getBin pkgs.lvm2}/bin/lvm
-
-        # Copy udev.
-        copy_bin_and_libs ${udev}/bin/udevadm
-        cp ${lib.getLib udev.kmod}/lib/libkmod.so* $out/lib
-        copy_bin_and_libs ${udev}/lib/systemd/systemd-sysctl
-        for BIN in ${udev}/lib/udev/*_id; do
-          copy_bin_and_libs $BIN
-        done
-        # systemd-udevd is only a symlink to udevadm these days
-        ln -sf udevadm $out/bin/systemd-udevd
-
-        # Copy modprobe.
-        copy_bin_and_libs ${pkgs.kmod}/bin/kmod
-        ln -sf kmod $out/bin/modprobe
-
-        # Copy multipath.
-        ${optionalString config.services.multipath.enable ''
-          copy_bin_and_libs ${config.services.multipath.package}/bin/multipath
-          copy_bin_and_libs ${config.services.multipath.package}/bin/multipathd
-          # Copy lib/multipath manually.
-          cp -rpv ${config.services.multipath.package}/lib/multipath $out/lib
-        ''}
-
-        # Copy secrets if needed.
-        #
-        # TODO: move out to a separate script; see #85000.
-        ${optionalString (!config.boot.loader.supportsInitrdSecrets) (
-          concatStringsSep "\n" (
-            mapAttrsToList (
-              dest: source:
-              let
-                source' = if source == null then dest else source;
-              in
-              ''
-                mkdir -p $(dirname "$out/secrets/${dest}")
-                # Some programs (e.g. ssh) doesn't like secrets to be
-                # symlinks, so we use `cp -L` here to match the
-                # behaviour when secrets are natively supported.
-                cp -Lr ${source'} "$out/secrets/${dest}"
-              ''
-            ) config.boot.initrd.secrets
-          )
-        )}
-
-        ${config.boot.initrd.extraUtilsCommands}
-
-        # Copy ld manually since it isn't detected correctly
-        cp -pv ${pkgs.stdenv.cc.libc.out}/lib/ld*.so.? $out/lib
-
-        # Copy all of the needed libraries in a consistent order so
-        # duplicates are resolved the same way.
-        find $out/bin $out/lib -type f | sort | while read BIN; do
-          echo "Copying libs for executable $BIN"
-          for LIB in $(${findLibs}/bin/find-libs $BIN); do
-            TGT="$out/lib/$(basename $LIB)"
-            if [ ! -f "$TGT" ]; then
-              SRC="$(readlink -e $LIB)"
-              cp -pdv "$SRC" "$TGT"
-            fi
-          done
-        done
-
-        # Strip binaries further than normal.
-        chmod -R u+w $out
-        stripDirs "$STRIP" "$RANLIB" "lib bin" "-s"
-
-        # Run patchelf to make the programs refer to the copied libraries.
-        find $out/bin $out/lib -type f | while read i; do
-          nuke-refs -e $out $i
-        done
-
-        find $out/bin -type f | while read i; do
-          echo "patching $i..."
-          patchelf --set-interpreter $out/lib/ld*.so.? --set-rpath $out/lib $i || true
-        done
-
-        find $out/lib -type f \! -name 'ld*.so.?' | while read i; do
-          echo "patching $i..."
-          patchelf --set-rpath $out/lib $i
-        done
-
-        if [ -z "${toString (pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform)}" ]; then
-        # Make sure that the patchelf'ed binaries still work.
-        echo "testing patched programs..."
-        set -x
-        $out/bin/ash -c 'echo hello world' | grep "hello world"
-        $out/bin/mount -V 2>&1 | grep -q "mount from util-linux"
-        $out/bin/blkid -V 2>&1 | grep -q 'libblkid'
-        $out/bin/udevadm --version
-        $out/bin/dmsetup --version 2>&1 | tee -a log | grep -q "version:"
-        LVM_SYSTEM_DIR=$out $out/bin/lvm version 2>&1 | tee -a log | grep -q "LVM"
-        ${optionalString config.services.multipath.enable ''
-          ($out/bin/multipath || true) 2>&1 | grep -q 'need to be root'
-          ($out/bin/multipathd || true) 2>&1 | grep -q 'need to be root'
-        ''}
-
-        ${config.boot.initrd.extraUtilsCommandsTest}
-        set +x
-        fi
-      ''; # */
-
-  # Networkd link files are used early by udev to set up interfaces early.
-  # This must be done in stage 1 to avoid race conditions between udev and
-  # network daemons.
-  linkUnits =
-    pkgs.runCommand "link-units"
-      {
-        allowedReferences = [ extraUtils ];
-        preferLocalBuild = true;
-      }
-      (
-        ''
-          mkdir -p $out
-          cp -v ${udev}/lib/systemd/network/*.link $out/
-        ''
-        + (
-          let
-            links = filterAttrs (n: v: hasSuffix ".link" n) config.systemd.network.units;
-            files = mapAttrsToList (n: v: "${v.unit}/${n}") links;
-          in
-          concatMapStringsSep "\n" (file: "cp -v ${file} $out/") files
-        )
-      );
-
-  udevRules =
-    pkgs.runCommand "udev-rules"
-      {
-        allowedReferences = [ extraUtils ];
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir -p $out
-
-        cp -v ${udev}/lib/udev/rules.d/60-cdrom_id.rules $out/
-        cp -v ${udev}/lib/udev/rules.d/60-persistent-storage.rules $out/
-        cp -v ${udev}/lib/udev/rules.d/75-net-description.rules $out/
-        cp -v ${udev}/lib/udev/rules.d/80-drivers.rules $out/
-        cp -v ${udev}/lib/udev/rules.d/80-net-setup-link.rules $out/
-        cp -v ${pkgs.lvm2}/lib/udev/rules.d/*.rules $out/
-        ${config.boot.initrd.extraUdevRulesCommands}
-
-        for i in $out/*.rules; do
-            substituteInPlace $i \
-              --replace ata_id ${extraUtils}/bin/ata_id \
-              --replace scsi_id ${extraUtils}/bin/scsi_id \
-              --replace cdrom_id ${extraUtils}/bin/cdrom_id \
-              --replace ${pkgs.coreutils}/bin/basename ${extraUtils}/bin/basename \
-              --replace ${pkgs.util-linux}/bin/blkid ${extraUtils}/bin/blkid \
-              --replace ${getBin pkgs.lvm2}/bin ${extraUtils}/bin \
-              --replace ${pkgs.mdadm}/sbin ${extraUtils}/sbin \
-              --replace ${pkgs.bash}/bin/sh ${extraUtils}/bin/sh \
-              --replace ${udev} ${extraUtils}
-        done
-
-        # Work around a bug in QEMU, which doesn't implement the "READ
-        # DISC INFORMATION" SCSI command:
-        #   https://bugzilla.redhat.com/show_bug.cgi?id=609049
-        # As a result, `cdrom_id' doesn't print
-        # ID_CDROM_MEDIA_TRACK_COUNT_DATA, which in turn prevents the
-        # /dev/disk/by-label symlinks from being created.  We need these
-        # in the NixOS installation CD, so use ID_CDROM_MEDIA in the
-        # corresponding udev rules for now.  This was the behaviour in
-        # udev <= 154.  See also
-        #   https://www.spinics.net/lists/hotplug/msg03935.html
-        substituteInPlace $out/60-persistent-storage.rules \
-          --replace ID_CDROM_MEDIA_TRACK_COUNT_DATA ID_CDROM_MEDIA
-      ''; # */
-
-  # The init script of boot stage 1 (loading kernel modules for
-  # mounting the root FS).
-  bootStage1 = pkgs.replaceVarsWith {
-    src = ./stage-1-init.sh;
-    isExecutable = true;
-
-    postInstall = ''
-      echo checking syntax
-      # check both with bash
-      ${pkgs.buildPackages.bash}/bin/sh -n $target
-      # and with ash shell, just in case
-      ${pkgs.buildPackages.busybox}/bin/ash -n $target
-    '';
-
-    replacements = {
-      shell = "${extraUtils}/bin/ash";
-
-      inherit linkUnits udevRules extraUtils;
-
-      inherit (config.boot) resumeDevice;
-
-      inherit (config.system.nixos) distroName;
-
-      inherit (config.system.build) earlyMountScript;
-
-      inherit (config.boot.initrd)
-        checkJournalingFS
-        verbose
-        preLVMCommands
-        preDeviceCommands
-        postDeviceCommands
-        postResumeCommands
-        postMountCommands
-        preFailCommands
-        kernelModules
-        stage1Greeting
-        ;
-
-      resumeDevices = map (sd: if sd ? device then sd.device else "/dev/disk/by-label/${sd.label}") (
-        filter (
-          sd:
-          hasPrefix "/dev/" sd.device
-          && !sd.randomEncryption.enable
-          # Don't include zram devices
-          && !(hasPrefix "/dev/zram" sd.device)
-        ) config.swapDevices
-      );
-
-      fsInfo =
-        let
-          f = fs: [
-            fs.mountPoint
-            (if fs.device != null then fs.device else "/dev/disk/by-label/${fs.label}")
-            fs.fsType
-            (builtins.concatStringsSep "," fs.options)
-          ];
-        in
-        pkgs.writeText "initrd-fsinfo" (concatStringsSep "\n" (concatMap f fileSystems));
-
-      setHostId = optionalString (config.networking.hostId != null) ''
-        hi="${config.networking.hostId}"
-        ${
-          if pkgs.stdenv.hostPlatform.isBigEndian then
-            ''
-              echo -ne "\x''${hi:0:2}\x''${hi:2:2}\x''${hi:4:2}\x''${hi:6:2}" > /etc/hostid
-            ''
-          else
-            ''
-              echo -ne "\x''${hi:6:2}\x''${hi:4:2}\x''${hi:2:2}\x''${hi:0:2}" > /etc/hostid
-            ''
-        }
-      '';
-    };
-  };
-
-  # The closure of the init script of boot stage 1 is what we put in
-  # the initial RAM disk.
-  initialRamdisk = pkgs.makeInitrd {
-    name = "initrd-${kernel-name}";
-    inherit (config.boot.initrd) compressor compressorArgs prepend;
-
-    contents = [
-      {
-        object = bootStage1;
-        symlink = "/init";
-      }
-      {
-        object = "${modulesClosure}/lib";
-        symlink = "/lib";
-      }
-      {
-        object = "${pkgs.kmod-blacklist-ubuntu}/modprobe.conf";
-        symlink = "/etc/modprobe.d/ubuntu.conf";
-      }
-      {
-        object = config.environment.etc."modprobe.d/nixos.conf".source;
-        symlink = "/etc/modprobe.d/nixos.conf";
-      }
-      {
-        object = pkgs.kmod-debian-aliases;
-        symlink = "/etc/modprobe.d/debian.conf";
-      }
-    ]
-    ++ lib.optionals config.services.multipath.enable [
-      {
-        object =
-          pkgs.runCommand "multipath.conf"
-            {
-              src = config.environment.etc."multipath.conf".text;
-              preferLocalBuild = true;
-            }
-            ''
-              target=$out
-              printf "$src" > $out
-              substituteInPlace $out \
-                --replace ${config.services.multipath.package}/lib ${extraUtils}/lib
-            '';
-        symlink = "/etc/multipath.conf";
-      }
-    ]
-    ++ (lib.mapAttrsToList (symlink: options: {
-      inherit symlink;
-      object = options.source;
-    }) config.boot.initrd.extraFiles);
-  };
-
   # Script to add secret files to the initrd at bootloader update time
   initialRamdiskSecretAppender =
     let
@@ -519,23 +127,6 @@ in
       '';
     };
 
-    boot.initrd.extraFiles = mkOption {
-      default = { };
-      type = types.attrsOf (
-        types.submodule {
-          options = {
-            source = mkOption {
-              type = types.package;
-              description = "The object to make available inside the initrd.";
-            };
-          };
-        }
-      );
-      description = ''
-        Extra files to link and copy in to the initrd.
-      '';
-    };
-
     boot.initrd.prepend = mkOption {
       default = [ ];
       type = types.listOf types.str;
@@ -560,92 +151,6 @@ in
       '';
     };
 
-    boot.initrd.preLVMCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed immediately before LVM discovery.
-      '';
-    };
-
-    boot.initrd.preDeviceCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed before udev is started to create
-        device nodes.
-      '';
-    };
-
-    boot.initrd.postDeviceCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed immediately after stage 1 of the
-        boot has loaded kernel modules and created device nodes in
-        {file}`/dev`.
-      '';
-    };
-
-    boot.initrd.postResumeCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed immediately after attempting to resume.
-      '';
-    };
-
-    boot.initrd.postMountCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed immediately after the stage 1
-        filesystems have been mounted.
-      '';
-    };
-
-    boot.initrd.preFailCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed before the failure prompt is shown.
-      '';
-    };
-
-    boot.initrd.extraUtilsCommands = mkOption {
-      internal = true;
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed in the builder of the
-        extra-utils derivation.  This can be used to provide
-        additional utilities in the initial ramdisk.
-      '';
-    };
-
-    boot.initrd.extraUtilsCommandsTest = mkOption {
-      internal = true;
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed in the builder of the
-        extra-utils derivation after patchelf has done its
-        job.  This can be used to test additional utilities
-        copied in extraUtilsCommands.
-      '';
-    };
-
-    boot.initrd.extraUdevRulesCommands = mkOption {
-      internal = true;
-      default = "";
-      type = types.lines;
-      description = ''
-        Shell commands to be executed in the builder of the
-        udev-rules derivation.  This can be used to add
-        additional udev rules in the initial ramdisk.
-      '';
-    };
-
     boot.initrd.compressor = mkOption {
       default = (
         if lib.versionAtLeast config.boot.kernelPackages.kernel.version "5.9" then "zstd" else "gzip"
@@ -696,29 +201,6 @@ in
       inherit (options.boot.supportedFilesystems) example type description;
     };
 
-    boot.initrd.verbose = mkOption {
-      default = true;
-      type = types.bool;
-      description = ''
-        Verbosity of the initrd. Please note that disabling verbosity removes
-        only the mandatory messages generated by the NixOS scripts. For a
-        completely silent boot, you might also want to set the two following
-        configuration options:
-
-        - `boot.consoleLogLevel = 0;`
-        - `boot.kernelParams = [ "quiet" "udev.log_level=3" ];`
-      '';
-    };
-
-    boot.initrd.stage1Greeting = mkOption {
-      type = types.str;
-      default = "<<< ${config.system.nixos.distroName} Stage 1 >>>";
-      defaultText = literalExpression ''"<<< ''${config.system.nixos.distroName} Stage 1 >>>"'';
-      description = ''
-        The greeting message displayed during NixOS stage 1 boot.
-      '';
-    };
-
     boot.loader.supportsInitrdSecrets = mkOption {
       internal = true;
       default = false;
@@ -750,15 +232,7 @@ in
   };
 
   config = mkIf config.boot.initrd.enable {
-    warnings = lib.optional (!config.boot.initrd.systemd.enable) ''
-      Scripted initrd is deprecated and scheduled for removal in 26.11. See the NixOS 26.05 release notes.
-    '';
-
     assertions = [
-      {
-        assertion = !config.boot.initrd.systemd.enable -> any (fs: fs.mountPoint == "/") fileSystems;
-        message = "The ‘fileSystems’ option does not specify your root file system.";
-      }
       {
         assertion =
           let
@@ -793,15 +267,10 @@ in
     system.build = mkMerge [
       {
         inherit
-          bootStage1
           initialRamdiskSecretAppender
-          extraUtils
           modulesClosure
           ;
       }
-
-      # generated in nixos/modules/system/boot/systemd/initrd.nix
-      (mkIf (!config.boot.initrd.systemd.enable) { inherit initialRamdisk; })
     ];
 
     system.requiredKernelConfig = with config.lib.kernelConfig; [
@@ -813,5 +282,8 @@ in
   };
 
   imports = [
+    (mkRemovedOptionModule [ "boot" "initrd" "extraFiles" ] "Scripted stage 1 has been removed.")
+    (mkRemovedOptionModule [ "boot" "initrd" "verbose" ] "Scripted stage 1 has been removed.")
+    (mkRemovedOptionModule [ "boot" "initrd" "stage1Greeting" ] "Scripted stage 1 has been removed.")
   ];
 }
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 2ec85afc9544..0ef8c6dabd39 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -16,7 +16,6 @@ let
     mapAttrsToList
     getBin
     concatStringsSep
-    mkEnableOption
     mkOption
     types
     literalExpression
@@ -177,32 +176,64 @@ let
 
 in
 {
-  imports = [
-    (lib.mkRemovedOptionModule [ "boot" "initrd" "systemd" "strip" ] ''
-      The option to strip ELF files in initrd has been removed.
-      It only saved ~1MiB of initramfs size, but caused a few issues
-      like unloadable kernel modules.
-    '')
-    (lib.mkRemovedOptionModule [
-      "boot"
-      "initrd"
-      "systemd"
-      "extraConfig"
-    ] "Use boot.initrd.systemd.settings.Manager instead.")
-  ];
+  imports =
+    let
+      obsoleteOpt =
+        opts: msgFn:
+        lib.flip map opts (
+          opt:
+          lib.mkRemovedOptionModule (
+            [
+              "boot"
+              "initrd"
+            ]
+            ++ opt
+          ) (msgFn (lib.concatStringsSep "." opt))
+        );
+    in
+    [
+      (lib.mkRemovedOptionModule [ "boot" "initrd" "systemd" "enable" ] ''
+        Scripted initrd has been removed.
+      '')
+      (lib.mkRemovedOptionModule [ "boot" "initrd" "systemd" "strip" ] ''
+        The option to strip ELF files in initrd has been removed.
+        It only saved ~1MiB of initramfs size, but caused a few issues
+        like unloadable kernel modules.
+      '')
+      (lib.mkRemovedOptionModule [
+        "boot"
+        "initrd"
+        "systemd"
+        "extraConfig"
+      ] "Use boot.initrd.systemd.settings.Manager instead.")
+    ]
+    ++
+      obsoleteOpt
+        [
+          [ "preFailCommands" ]
+          [ "preDeviceCommands" ]
+          [ "preLVMCommands" ]
+          [ "postDeviceCommands" ]
+          [ "postResumeCommands" ]
+          [ "postMountCommands" ]
+        ]
+        (name: ''
+          systemd stage 1 does not support `boot.initrd.${name}`. Instead, create systemd services using the `boot.initrd.systemd.services` options, which has an API matching the stage 2 `systemd.services` options. Refer to `bootup(7)`, specifically the sections on "Bootup in the Initrd" and "System Manager Bootup", for information about when various units happen, and order services accordingly.
+        '')
+    ++
+      obsoleteOpt
+        [
+          [ "extraUtilsCommands" ]
+          [ "extraUtilsCommandsTest" ]
+        ]
+        (name: ''
+          systemd stage 1 does not support `boot.initrd.${name}`. Instead, use `boot.initrd.systemd.initrdBin`, `boot.initrd.systemd.extraBin`, `boot.initrd.systemd.contents`, or `boot.initrd.systemd.storePaths` to add files to the initrd.
+        '')
+    ++ obsoleteOpt [ [ "extraUdevRulesCommands" ] ] (name: ''
+      systemd stage 1 does not support `boot.initrd.${name}`. Instead, use `boot.initrd.services.udev` to configure udev.
+    '');
 
   options.boot.initrd.systemd = {
-    enable = mkEnableOption "systemd in initrd" // {
-      default = true;
-      description = ''
-        Whether to enable systemd in initrd. The unit options such as
-        {option}`boot.initrd.systemd.services` are the same as their
-        stage 2 counterparts such as {option}`systemd.services`,
-        except that `restartTriggers` and `reloadTriggers` are not
-        supported.
-      '';
-    };
-
     package = lib.mkOption {
       type = lib.types.package;
       default = config.systemd.package;
@@ -475,54 +506,14 @@ in
     };
   };
 
-  config = mkIf (config.boot.initrd.enable && cfg.enable) {
-    assertions =
-      let
-        obsoleteOpt =
-          opts: msgFn:
-          lib.flip map opts (opt: {
-            assertion = lib.attrByPath opt (throw "impossible") config.boot.initrd == "";
-            message = ''
-              ${msgFn (lib.concatStringsSep "." opt)}
-                  Definitions:
-              ${lib.concatMapStringsSep "\n" ({ file, ... }: "    - ${file}")
-                (lib.attrByPath opt (throw "impossible") options.boot.initrd).definitionsWithLocations
-              }
-            '';
-          });
-      in
-      [
-        {
-          assertion =
-            cfg.root == "fstab" -> any (fs: fs.mountPoint == "/") (builtins.attrValues config.fileSystems);
-          message = "The ‘fileSystems’ option does not specify your root file system.";
-        }
-      ]
-      ++
-        obsoleteOpt
-          [
-            [ "preFailCommands" ]
-            [ "preDeviceCommands" ]
-            [ "preLVMCommands" ]
-            [ "postDeviceCommands" ]
-            [ "postResumeCommands" ]
-            [ "postMountCommands" ]
-          ]
-          (name: ''
-            systemd stage 1 does not support `boot.initrd.${name}`. Instead, create systemd services using the `boot.initrd.systemd.services` options, which has an API matching the stage 2 `systemd.services` options. Refer to `bootup(7)`, specifically the sections on "Bootup in the Initrd" and "System Manager Bootup", for information about when various units happen, and order services accordingly.
-          '')
-      ++
-        obsoleteOpt
-          [
-            [ "extraUtilsCommands" ]
-            [ "extraUtilsCommandsTest" ]
-          ]
-          (name: ''
-            systemd stage 1 does not support `boot.initrd.${name}`. Instead, use `boot.initrd.systemd.initrdBin`, `boot.initrd.systemd.extraBin`, `boot.initrd.systemd.contents`, or `boot.initrd.systemd.storePaths` to add files to the initrd.
-          '')
-      ++ obsoleteOpt [ [ "extraUdevRulesCommands" ] ] (name: ''
-        systemd stage 1 does not support `boot.initrd.${name}`. Instead, use `boot.initrd.services.udev` to configure udev.
-      '');
+  config = mkIf config.boot.initrd.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.root == "fstab" -> any (fs: fs.mountPoint == "/") (builtins.attrValues config.fileSystems);
+        message = "The ‘fileSystems’ option does not specify your root file system.";
+      }
+    ];
 
     system.build = { inherit initialRamdisk; };
 
