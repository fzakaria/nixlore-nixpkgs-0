From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zfs_2_4: apply patch for #18366 (dedup=on data corruption)
Date: Fri, 26 Jun 2026 20:44:57 +0000
Message-ID: <535742.c4813296556@nixpkgs.nixlore.dev>
In-Reply-To: <535742@nixpkgs.nixlore.dev>
References: <535742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535742#issuecomment-4813296556
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535742 --additional-package zfs_2_4.tests`
Commit: `fd7cd5390f2b9232fae7244157a0bcee639ad864`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- diffoscope
- zfs_2_4.tests.series_2_4

  :white_check_mark: 54 packages built:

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
- linuxKernel.packages.linux_5_10.zfs_2_4
- linuxKernel.packages.linux_5_15.zfs_2_4
- linuxKernel.packages.linux_6_1.zfs_2_4
- linuxKernel.packages.linux_6_12.zfs_2_4
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4)
- linuxKernel.packages.linux_6_6.zfs_2_4
- linuxKernel.packages.linux_7_0.zfs_2_4
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4)
- linuxPackages_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_2_4, linuxPackages_xanmod_stable.zfs_2_4)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4)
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
- zfs (zfs_2_4)
- zfs_2_4.tests.installer
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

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
===== 2 failed, 735 passed, 45 skipped, 6 deselected, 1 xpassed in 58.52s ======</pre>

zfs_2_4.tests.series_2_4
<pre>machine # [   11.711966] dhcpcd[778]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   11.713366] dhcpcd[778]: eth0: adding route to 10.0.2.0/24
machine # [   11.714540] dhcpcd[778]: eth0: adding default route via 10.0.2.2
machine # [   11.757971] systemd[1]: Started DHCP Client.
machine # [   11.760741] systemd[1]: Reached target Multi-User System.
machine # [   11.762250] systemd[1]: Startup finished in 1.742s (kernel) + 10.019s (userspace) = 11.762s.
machine: (finished: waiting for unit multi-user.target, in 13.53 seconds)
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
kill QemuMachine (pid 56)
machine # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.11 seconds)</pre>
