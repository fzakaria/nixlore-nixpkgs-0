From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: build an ESP-only image with useBootLoader + systemd-boot
Date: Mon, 07 Sep 2026 14:13:09 +0000
Message-ID: <560887.c5571896421@nixpkgs.nixlore.dev>
In-Reply-To: <560887@nixpkgs.nixlore.dev>
References: <560887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560887#issuecomment-5571896421
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Command:
 ```
nixpkgs-review pr 560887 --checkout commit --allow aliases  \
  --package=nixosTests.systemd-boot \
  --package=nixosTests.bootspec.{basic,extensions,initrd,initrd-secrets,specialisation} \
  --package=nixosTests.extra-initrd.systemd-boot \
  --package=nixosTests.initrd-luks-empty-passphrase \
  --package=nixosTests.systemd-initrd-luks-empty-passphrase \
  --package=nixosTests.luks \
  --package=nixosTests.lvm2.lvm-raid-sd-stage-1-linux-{5_10,6_1,6_6,6_12,latest} \
  --package=nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-{5_10,5_15,6_1,6_6,6_12,latest} \
  --package=nixosTests.lvm2.lvm-vdo-sd-stage-1-linux-latest \
  --package=nixosTests.systemd-initrd-btrfs-raid \
  --package=nixosTests.systemd-initrd-luks-{fido2,keyfile,password,tpm2,unl0kr} \
  --package=nixosTests.systemd-initrd-swraid \
  --package=nixosTests.tang \
  --package=nixosTests.tzpfms \
  --package=nixosTests.zfs.{series_2_3,series_2_4,unstable,unstableWithSystemdStage1}
```
Commit: `24c51540e4340353caed643981d2442a9dd15f27`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- nixosTests.lvm2.lvm-raid-sd-stage-1-linux-5_10
- nixosTests.lvm2.lvm-raid-sd-stage-1-linux-6_1
- nixosTests.lvm2.lvm-raid-sd-stage-1-linux-6_6
- nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-5_10
- nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-5_15
- nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-6_1
- nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-6_6

  :white_check_mark: 48 tests built:

- nixosTests.bootspec.basic
- nixosTests.bootspec.extensions
- nixosTests.bootspec.initrd
- nixosTests.bootspec.initrd-secrets
- nixosTests.bootspec.specialisation
- nixosTests.extra-initrd.systemd-boot
- nixosTests.initrd-luks-empty-passphrase
- nixosTests.luks
- nixosTests.lvm2.lvm-raid-sd-stage-1-linux-6_12
- nixosTests.lvm2.lvm-raid-sd-stage-1-linux-latest
- nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-6_12
- nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-latest
- nixosTests.lvm2.lvm-vdo-sd-stage-1-linux-latest
- nixosTests.systemd-boot.basic
- nixosTests.systemd-boot.basicXbootldr
- nixosTests.systemd-boot.bootCounting
- nixosTests.systemd-boot.bootCountingSpecialisation
- nixosTests.systemd-boot.defaultEntry
- nixosTests.systemd-boot.defaultEntryWithBootCounting
- nixosTests.systemd-boot.edk2-uefi-shell
- nixosTests.systemd-boot.entryFilenameXbootldr
- nixosTests.systemd-boot.extraEntries
- nixosTests.systemd-boot.extraFiles
- nixosTests.systemd-boot.fallback
- nixosTests.systemd-boot.garbage-collect-entry
- nixosTests.systemd-boot.garbageCollectEntryWithBootCounting
- nixosTests.systemd-boot.memtest86
- nixosTests.systemd-boot.memtestSortKey
- nixosTests.systemd-boot.netbootxyz
- nixosTests.systemd-boot.secureBoot
- nixosTests.systemd-boot.specialisation
- nixosTests.systemd-boot.switch-test
- nixosTests.systemd-boot.update
- nixosTests.systemd-boot.windows
- nixosTests.systemd-initrd-btrfs-raid
- nixosTests.systemd-initrd-luks-empty-passphrase
- nixosTests.systemd-initrd-luks-fido2
- nixosTests.systemd-initrd-luks-keyfile
- nixosTests.systemd-initrd-luks-password
- nixosTests.systemd-initrd-luks-tpm2
- nixosTests.systemd-initrd-luks-unl0kr
- nixosTests.systemd-initrd-swraid
- nixosTests.tang
- nixosTests.tzpfms
- nixosTests.zfs.series_2_3
- nixosTests.zfs.series_2_4
- nixosTests.zfs.unstable
- nixosTests.zfs.unstableWithSystemdStage1

---

Error logs: `x86_64-linux`

nixosTests.lvm2.lvm-raid-sd-stage-1-linux-5_10
<pre>machine: must succeed: mkfs.xfs  -i nrext64=0  /dev/test_vg/test_lv
machine # mkfs.xfs: small data volume, ignoring data volume stripe unit 128 and stripe width 256
machine: (finished: must succeed: mkfs.xfs  -i nrext64=0  /dev/test_vg/test_lv, in 0.68 seconds)
machine: must succeed: mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt
machine # [   22.005343] SGI XFS with ACLs, security attributes, realtime, scrub, quota, no debug enabled
machine # [   22.013372] XFS (dm-2): Superblock has unknown incompatible features (0xc0) enabled.
machine # [   22.015320] XFS (dm-2): Filesystem cannot be safely mounted by this kernel.
machine # [   22.017439] XFS (dm-2): SB validate failed with error -22.
machine # mount: /mnt: wrong fs type, bad option, bad superblock on /dev/mapper/test_vg-test_lv, missing codepage or helper program, or other error.
machine #        dmesg(1) may have more information after failed mount system call.
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 7, in &lt;module&gt;
!!!     machine.succeed(&quot;mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt&quot;)
!!!
!!! RequestedAssertionFailed: command `mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt` failed (exit code 32)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.06 seconds)</pre>

nixosTests.lvm2.lvm-raid-sd-stage-1-linux-6_1
<pre>machine: must succeed: mkfs.xfs  /dev/test_vg/test_lv
machine # mkfs.xfs: small data volume, ignoring data volume stripe unit 128 and stripe width 256
machine: (finished: must succeed: mkfs.xfs  /dev/test_vg/test_lv, in 0.15 seconds)
machine: must succeed: mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt
machine # [   23.262089] SGI XFS with ACLs, security attributes, realtime, scrub, quota, no debug enabled
machine # [   23.272665] XFS (dm-2): Superblock has unknown incompatible features (0xc0) enabled.
machine # [   23.273528] XFS (dm-2): Filesystem cannot be safely mounted by this kernel.
machine # [   23.274517] XFS (dm-2): SB validate failed with error -22.
machine # mount: /mnt: wrong fs type, bad option, bad superblock on /dev/mapper/test_vg-test_lv, missing codepage or helper program, or other error.
machine #        dmesg(1) may have more information after failed mount system call.
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 7, in &lt;module&gt;
!!!     machine.succeed(&quot;mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt&quot;)
!!!
!!! RequestedAssertionFailed: command `mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt` failed (exit code 32)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.06 seconds)</pre>

nixosTests.lvm2.lvm-raid-sd-stage-1-linux-6_6
<pre>machine: must succeed: mkfs.xfs  /dev/test_vg/test_lv
machine # mkfs.xfs: small data volume, ignoring data volume stripe unit 128 and stripe width 256
machine: (finished: must succeed: mkfs.xfs  /dev/test_vg/test_lv, in 0.21 seconds)
machine: must succeed: mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt
machine # [   20.806221] SGI XFS with ACLs, security attributes, realtime, scrub, quota, no debug enabled
machine # [   20.816696] XFS (dm-2): Superblock has unknown incompatible features (0xc0) enabled.
machine # [   20.818170] XFS (dm-2): Filesystem cannot be safely mounted by this kernel.
machine # [   20.819785] XFS (dm-2): SB validate failed with error -22.
machine # mount: /mnt: wrong fs type, bad option, bad superblock on /dev/mapper/test_vg-test_lv, missing codepage or helper program, or other error.
machine #        dmesg(1) may have more information after failed mount system call.
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 7, in &lt;module&gt;
!!!     machine.succeed(&quot;mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt&quot;)
!!!
!!! RequestedAssertionFailed: command `mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt` failed (exit code 32)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.07 seconds)</pre>

nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-5_10
<pre>machine: (finished: must succeed: lvcreate -n test_lv -V 16G --thinpool test_thin_pool test_vg, in 0.78 seconds)
machine: must succeed: mkfs.xfs  -i nrext64=0  /dev/test_vg/test_lv
machine: (finished: must succeed: mkfs.xfs  -i nrext64=0  /dev/test_vg/test_lv, in 0.42 seconds)
machine: must succeed: mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt
machine # [   22.270049] SGI XFS with ACLs, security attributes, realtime, scrub, quota, no debug enabled
machine # [   22.281703] XFS (dm-4): Superblock has unknown incompatible features (0xc0) enabled.
machine # [   22.283699] XFS (dm-4): Filesystem cannot be safely mounted by this kernel.
machine # [   22.285740] XFS (dm-4): SB validate failed with error -22.
machine # mount: /mnt: wrong fs type, bad option, bad superblock on /dev/mapper/test_vg-test_lv, missing codepage or helper program, or other error.
machine #        dmesg(1) may have more information after failed mount system call.
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     machine.succeed(&quot;mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt&quot;)
!!!
!!! RequestedAssertionFailed: command `mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt` failed (exit code 32)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.07 seconds)</pre>

nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-5_15
<pre>machine: (finished: must succeed: lvcreate -n test_lv -V 16G --thinpool test_thin_pool test_vg, in 0.77 seconds)
machine: must succeed: mkfs.xfs  -i nrext64=0  /dev/test_vg/test_lv
machine: (finished: must succeed: mkfs.xfs  -i nrext64=0  /dev/test_vg/test_lv, in 0.39 seconds)
machine: must succeed: mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt
machine # [   23.284296] SGI XFS with ACLs, security attributes, realtime, scrub, quota, no debug enabled
machine # [   23.292346] XFS (dm-4): Superblock has unknown incompatible features (0xc0) enabled.
machine # [   23.294270] XFS (dm-4): Filesystem cannot be safely mounted by this kernel.
machine # [   23.296255] XFS (dm-4): SB validate failed with error -22.
machine # mount: /mnt: wrong fs type, bad option, bad superblock on /dev/mapper/test_vg-test_lv, missing codepage or helper program, or other error.
machine #        dmesg(1) may have more information after failed mount system call.
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     machine.succeed(&quot;mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt&quot;)
!!!
!!! RequestedAssertionFailed: command `mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt` failed (exit code 32)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.06 seconds)</pre>

nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-6_1
<pre>machine: (finished: must succeed: lvcreate -n test_lv -V 16G --thinpool test_thin_pool test_vg, in 1.18 seconds)
machine: must succeed: mkfs.xfs  /dev/test_vg/test_lv
machine: (finished: must succeed: mkfs.xfs  /dev/test_vg/test_lv, in 0.28 seconds)
machine: must succeed: mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt
machine # [   20.353148] SGI XFS with ACLs, security attributes, realtime, scrub, quota, no debug enabled
machine # [   20.359556] XFS (dm-4): Superblock has unknown incompatible features (0xc0) enabled.
machine # [   20.360441] XFS (dm-4): Filesystem cannot be safely mounted by this kernel.
machine # [   20.361397] XFS (dm-4): SB validate failed with error -22.
machine # mount: /mnt: wrong fs type, bad option, bad superblock on /dev/mapper/test_vg-test_lv, missing codepage or helper program, or other error.
machine #        dmesg(1) may have more information after failed mount system call.
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     machine.succeed(&quot;mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt&quot;)
!!!
!!! RequestedAssertionFailed: command `mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt` failed (exit code 32)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.05 seconds)</pre>

nixosTests.lvm2.lvm-thinpool-sd-stage-1-linux-6_6
<pre>machine: (finished: must succeed: lvcreate -n test_lv -V 16G --thinpool test_thin_pool test_vg, in 1.18 seconds)
machine: must succeed: mkfs.xfs  /dev/test_vg/test_lv
machine: (finished: must succeed: mkfs.xfs  /dev/test_vg/test_lv, in 0.25 seconds)
machine: must succeed: mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt
machine # [   20.022369] SGI XFS with ACLs, security attributes, realtime, scrub, quota, no debug enabled
machine # [   20.029355] XFS (dm-4): Superblock has unknown incompatible features (0xc0) enabled.
machine # [   20.030294] XFS (dm-4): Filesystem cannot be safely mounted by this kernel.
machine # [   20.031389] XFS (dm-4): SB validate failed with error -22.
machine # mount: /mnt: wrong fs type, bad option, bad superblock on /dev/mapper/test_vg-test_lv, missing codepage or helper program, or other error.
machine #        dmesg(1) may have more information after failed mount system call.
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     machine.succeed(&quot;mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt&quot;)
!!!
!!! RequestedAssertionFailed: command `mkdir -p /mnt &amp;&amp; mount /dev/test_vg/test_lv /mnt &amp;&amp; echo hello &gt; /mnt/test &amp;&amp; umount /mnt` failed (exit code 32)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.04 seconds)</pre>
