From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] zfs_2_3: 2.3.7 -> 2.3.8, zfs_2_4: 2.4.2 -> 2.4.3
Date: Thu, 25 Jun 2026 02:59:26 +0000
Message-ID: <531060.c4795428209@nixpkgs.nixlore.dev>
In-Reply-To: <531060@nixpkgs.nixlore.dev>
References: <531060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531060#issuecomment-4795428209
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531060 --additional-package zfs_2_4.tests --additional-package zfs_2_3.tests`
Commit: `bdb995940d8f6baa4ede61c76fe57d7936dbcde0`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxPackages_latest.zfs_2_3
- linuxPackages_latest.zfs_2_4
- linuxPackages_latest.zfs_unstable

  :x: 4 packages failed to build:

- diffoscope
- zfs_2_3
- zfs_2_3.tests.series_2_3
- zfs_2_4.tests.series_2_4

  :white_check_mark: 64 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- collectd
- easysnap
- facter
- fdroidserver
- field-monitor
- gnome-boxes
- kdePackages.kpmcore
- kdePackages.partitionmanager
- libguestfs (python313Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- linuxKernel.packages.linux_5_10.zfs_2_3
- linuxKernel.packages.linux_5_10.zfs_2_4 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_3
- linuxKernel.packages.linux_5_15.zfs_2_4 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_18.zfs_2_3)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_7_0.zfs_2_3
- linuxKernel.packages.linux_7_0.zfs_2_4 (linuxKernel.packages.linux_7_0.zfs_unstable)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3)
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4, linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_latest.zfs_2_3, linuxPackages_xanmod_stable.zfs_2_3)
- linuxPackages_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_2_4, linuxPackages_xanmod_latest.zfs_unstable, linuxPackages_xanmod_stable.zfs_2_4, linuxPackages_xanmod_stable.zfs_unstable)
- linuxPackages_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_2_3)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4, linuxPackages_zen.zfs_unstable)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python314Packages.guestfs
- python314Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sanoid
- tzpfms
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- zfs (zfs_2_4, zfs_unstable)
- zfs_2_3.tests.installer (zfs_2_4.tests.installer)
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `x86_64-linux`

diffoscope
<pre>tests/comparators/test_zip.py:102:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

difference = &lt;Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []&gt;
filename = &#x27;zip2_zipdetails_expected_diff&#x27;

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
&gt;       assert seen == expected
               ^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/data.py:64: AssertionError
=========================== short test summary info ============================
FAILED tests/comparators/test_zip.py::test_metadata - AssertionError
FAILED tests/comparators/test_zip.py::test_extra_fields - AssertionError
===== 2 failed, 735 passed, 45 skipped, 6 deselected, 1 xpassed in 51.08s ======</pre>

zfs_2_3.tests.series_2_3
<pre>machine # [   13.695911] dhcpcd[770]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   13.710170] dhcpcd[770]: eth0: adding route to 10.0.2.0/24
machine # [   13.717285] dhcpcd[770]: eth0: adding default route via 10.0.2.2
machine # [   13.790089] systemd[1]: Started DHCP Client.
machine # [   13.795532] systemd[1]: Reached target Multi-User System.
machine # [   13.797884] systemd[1]: Startup finished in 2.038s (kernel) + 11.759s (userspace) = 13.797s.
machine: (finished: waiting for unit multi-user.target, in 15.96 seconds)
machine: must succeed: zfs set sharesmb=on rpool/shared_smb
machine # cannot open &#x27;rpool/shared_smb&#x27;: dataset does not exist
machine: output:
!!! Test &quot;sharesmb works&quot; failed with error: &quot;command `zfs set sharesmb=on rpool/shared_smb` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 21, in &lt;module&gt;
!!!     machine.succeed(&quot;zfs set sharesmb=on rpool/shared_smb&quot;)
!!!
!!! RequestedAssertionFailed: command `zfs set sharesmb=on rpool/shared_smb` failed (exit code 1)
cleanup
kill QemuMachine (pid 65)
machine # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.16 seconds)</pre>

zfs_2_4.tests.series_2_4
<pre>machine # [   12.337902] dhcpcd[701]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   12.339394] dhcpcd[701]: eth0: adding route to 10.0.2.0/24
machine # [   12.340586] dhcpcd[701]: eth0: adding default route via 10.0.2.2
machine # [   12.382252] systemd[1]: Started DHCP Client.
machine # [   12.385580] systemd[1]: Reached target Multi-User System.
machine # [   12.387195] systemd[1]: Startup finished in 2.017s (kernel) + 10.368s (userspace) = 12.386s.
machine: (finished: waiting for unit multi-user.target, in 14.94 seconds)
machine: must succeed: zfs set sharesmb=on rpool/shared_smb
machine # cannot open &#x27;rpool/shared_smb&#x27;: dataset does not exist
machine: output:
!!! Test &quot;sharesmb works&quot; failed with error: &quot;command `zfs set sharesmb=on rpool/shared_smb` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 21, in &lt;module&gt;
!!!     machine.succeed(&quot;zfs set sharesmb=on rpool/shared_smb&quot;)
!!!
!!! RequestedAssertionFailed: command `zfs set sharesmb=on rpool/shared_smb` failed (exit code 1)
cleanup
kill QemuMachine (pid 55)
machine # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.14 seconds)</pre>
