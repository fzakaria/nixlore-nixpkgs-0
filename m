From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: extra-utils (part of boot/stage-1) with xfs root partition
Date: Mon, 08 Sep 2025 18:21:02 +0000
Message-ID: <441269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441269
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Try to build this extremely cut-down system derivation and you should get a build failure:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/release-25.05";
  };
  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.demo = nixpkgs.lib.nixosSystem {
      modules = [{
        system.stateVersion = "25.05";
        nix.registry.nixpkgs.flake = nixpkgs;
        nixpkgs.hostPlatform = "x86_64-linux";
        boot.loader.grub.device = "nodev";

        fileSystems."/" = {
          device = "/dev/sda1";
          fsType = "xfs";
        };
      }];
    };
  };
}
```
e.g. like this:
```none
$ nix build "path:$(pwd)#nixosConfigurations.demo.config.system.build.toplevel"
error: builder for '/nix/store/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv' failed with exit code 1
```
Full log for the failed build is below.  It's not super informative, but I _think_ the proximate cause is that `fsck.xfs` has been mangled in transit from xfsprogs-6.13.0 to extra-utils:
```none
$ /nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs /dev/no-such-device
/nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs: /dev/no-such-device does not exist
$ /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs /dev/no-such-device
bash: /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs: cannot execute: required file not found
$ head -n1 /nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs
==> /nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs <==
#!/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/sh -f

==> /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs <==
#!/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bash-5.2p37/bin/sh -f
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
'/nix/store/bm6hjf5pdj2xdzfmmz3y67fsjrjzfira-busybox-1.36.1/sbin/[' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/['
# ... 800 more lines of copying stuff from busybox omitted for length ...
'/nix/store/bm6hjf5pdj2xdzfmmz3y67fsjrjzfira-busybox-1.36.1/bin/zcip' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/zcip'
'/nix/store/vpd8njss15lisp1vgp9ail2x9q5s88pc-util-linux-2.41.1-bin/sbin/blkid' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/blkid'
'/nix/store/7ks1nc928ncnvp1fbsbbnhn0ycr3rn0z-lvm2-2.03.31-bin/bin/dmsetup' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/dmsetup'
'/nix/store/7ks1nc928ncnvp1fbsbbnhn0ycr3rn0z-lvm2-2.03.31-bin/bin/lvm' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/lvm'
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/bin/udevadm' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/udevadm'
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/lib/systemd/systemd-sysctl' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/systemd-sysctl'
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/lib/udev/ata_id' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/ata_id'
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/lib/udev/cdrom_id' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/cdrom_id'
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/lib/udev/dmi_memory_id' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/dmi_memory_id'
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/lib/udev/fido_id' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fido_id'
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/lib/udev/scsi_id' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/scsi_id'
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/lib/udev/v4l_id' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/v4l_id'
'/nix/store/ql1qcpnvpscrxi0vjky3w1v079llvkx1-kmod-31/bin/kmod' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/kmod'
'/nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs'
'/nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/xfs_repair' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/xfs_repair'
'/nix/store/v0hf0465c5pr21hvvc034akr6f9qg8f6-e2fsprogs-1.47.2-bin/sbin/e2fsck' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/e2fsck'
'/nix/store/v0hf0465c5pr21hvvc034akr6f9qg8f6-e2fsprogs-1.47.2-bin/sbin/tune2fs' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/tune2fs'
'/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.ext2' -> 'e2fsck'
'/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.ext3' -> 'e2fsck'
'/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.ext4' -> 'e2fsck'
'/nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/ld-linux-x86-64.so.2' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/ld-linux-x86-64.so.2'
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/ata_id
'/nix/store/iq67az90s1wh3962rnja9cpvnzfh8kpg-systemd-257.8/lib/systemd/libsystemd-shared-257.so' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libsystemd-shared-257.so'
'/nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libc.so.6' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libc.so.6'
'/nix/store/8smmj5gbhnnqaf28qxak4xv57ccgm96p-acl-2.3.2/lib/libacl.so.1.1.2302' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libacl.so.1'
'/nix/store/dsjnlcin903bggszyv7yskcqfsxb5yll-util-linux-minimal-2.41.1-lib/lib/libblkid.so.1.1.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libblkid.so.1'
'/nix/store/yv688zhzj985cbqxhkgwgy51y1hyy6l7-libcap-2.75-lib/lib/libcap.so.2.75' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcap.so.2'
'/nix/store/mqdzkx7md35lbx1klh4hjlwn5912gmvd-libxcrypt-4.4.38/lib/libcrypt.so.2.0.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcrypt.so.2'
'/nix/store/dsjnlcin903bggszyv7yskcqfsxb5yll-util-linux-minimal-2.41.1-lib/lib/libmount.so.1.1.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libmount.so.1'
'/nix/store/adh72qn1r2c4nflkgkv3sdv7aag0p9z5-openssl-3.4.2/lib/libcrypto.so.3' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcrypto.so.3'
'/nix/store/j27vfym88320q12vnz1qcipdmgjmb3w9-linux-pam-1.6.1/lib/libpam.so.0.85.1' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libpam.so.0'
'/nix/store/ws2lrig1jwpyz527vdd4cs4i5mii1c71-libseccomp-2.6.0-lib/lib/libseccomp.so.2.6.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libseccomp.so.2'
'/nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libm.so.6' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libm.so.6'
'/nix/store/ik62z14lxr205b5gzfh4cjcla6gh9l6z-attr-2.5.2/lib/libattr.so.1.1.2502' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libattr.so.1'
'/nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libdl.so.2' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libdl.so.2'
'/nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libpthread.so.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libpthread.so.0'
'/nix/store/ahccav3k9vp6z535zdag0xh64b2vq7k6-audit-4.1.0-lib/lib/libaudit.so.1.0.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libaudit.so.1'
'/nix/store/nc1nfwjswm1kqg0wsxspsjdfbbny5n2s-libcap-ng-0.8.5/lib/libcap-ng.so.0.0.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcap-ng.so.0'
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/blkid
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/busybox
'/nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libresolv.so.2' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libresolv.so.2'
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/cdrom_id
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/dmi_memory_id
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/dmsetup
'/nix/store/w0qwr04xgp6rscs3dsf14fxibllm0hn5-lvm2-2.03.31-lib/lib/libdevmapper.so.1.02' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libdevmapper.so.1.02'
'/nix/store/h21vrfz24qvbb7s33nc5z6asckw4g6fa-systemd-minimal-libs-257.8/lib/libudev.so.1.7.10' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libudev.so.1'
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/e2fsck
'/nix/store/j6lnygrchfwvjy9403h0azm6xxsrhghm-e2fsprogs-1.47.2/lib/libext2fs.so.2.4' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libext2fs.so.2'
'/nix/store/j6lnygrchfwvjy9403h0azm6xxsrhghm-e2fsprogs-1.47.2/lib/libcom_err.so.2.1' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcom_err.so.2'
'/nix/store/dsjnlcin903bggszyv7yskcqfsxb5yll-util-linux-minimal-2.41.1-lib/lib/libuuid.so.1.3.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libuuid.so.1'
'/nix/store/j6lnygrchfwvjy9403h0azm6xxsrhghm-e2fsprogs-1.47.2/lib/libe2p.so.2.3' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libe2p.so.2'
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fido_id
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs
patchelf: not an ELF executable
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/kmod
'/nix/store/ahw6fr4wihcyq1rbx9ivi4qv6zmn10gg-zstd-1.5.7/lib/libzstd.so.1.5.7' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libzstd.so.1'
'/nix/store/6h1mjkhy5rmg1zqwfqlqqrymi67kkr2q-xz-5.8.1/lib/liblzma.so.5.8.1' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liblzma.so.5'
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/lvm
'/nix/store/h21vrfz24qvbb7s33nc5z6asckw4g6fa-systemd-minimal-libs-257.8/lib/libsystemd.so.0.40.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libsystemd.so.0'
'/nix/store/sd81y4yc77f4fddvxa3h43pl7dqi3kvn-libaio-0.3.113/lib/libaio.so.1.0.2' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libaio.so.1'
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/scsi_id
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/systemd-sysctl
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/tune2fs
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/udevadm
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/v4l_id
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/xfs_repair
'/nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/librt.so.1' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/librt.so.1'
'/nix/store/4fg8f204i1wcjvmlp03b5f3m2r6jxh73-liburcu-0.15.2/lib/liburcu.so.8.1.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liburcu.so.8'
'/nix/store/4fg8f204i1wcjvmlp03b5f3m2r6jxh73-liburcu-0.15.2/lib/liburcu-common.so.8.1.0' -> '/nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liburcu-common.so.8'
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/ld-linux-x86-64.so.2
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libkmod.so
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libkmod.so.2
Copying libs for executable /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libkmod.so.2.4.1
stripping (with command strip and flags -s) in  /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/blkid...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/busybox...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/dmsetup...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/lvm...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/udevadm...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/systemd-sysctl...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/ata_id...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/cdrom_id...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/dmi_memory_id...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fido_id...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/scsi_id...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/v4l_id...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/kmod...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs...
patchelf: not an ELF executable
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/xfs_repair...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/e2fsck...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/tune2fs...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libkmod.so...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libkmod.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libkmod.so.2.4.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libsystemd-shared-257.so...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libc.so.6...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libacl.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libblkid.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcap.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcrypt.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libmount.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcrypto.so.3...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libpam.so.0...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libseccomp.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libm.so.6...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libattr.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libdl.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libpthread.so.0...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libaudit.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcap-ng.so.0...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libresolv.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libdevmapper.so.1.02...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libudev.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libext2fs.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcom_err.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libuuid.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libe2p.so.2...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libzstd.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liblzma.so.5...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libsystemd.so.0...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libaio.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/librt.so.1...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liburcu.so.8...
patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liburcu-common.so.8...
testing patched programs...
```
### Additional context

There is no further output to the log after "testing patched programs".  Independent of the actual _fix_ for this bug, I suggest that adding `set -x` right after [line 226 of stage-1.nix](https://github.com/NixOS/nixpkgs/blob/d8c405df56e6edf170297a0cbcc6edc8a4f22771/nixos/modules/system/boot/stage-1.nix#L226) would make this derivation easier to troubleshoot in the future.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41-gentoo, Gentoo, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version:
    ```
    nix-env (Lix, like Nix) 2.93.3
    System type: x86_64-linux
    Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
    Features: gc, signed-caches
    System configuration file: /etc/nix/nix.conf
    User configuration files: /home/zack/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
    Store directory: /nix/store
    State directory: /nix/var/nix
    Data directory: /nix/store/zi33b1yz473h6izvwsnrfh6hcp7ilkmb-lix-2.93.3/share
    ```
 - nixpkgs: `/nix/store/4bdm5fcwix168v4l6rr9p7a9iafgp6zs-source`

### Notify maintainers

(as this is not a normal package I'm tagging the last three people to make a non-treewide commit to boot/stage-1.nix)

@SuperSandro2000 @ElvishJerricco @jmbaur

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441269
