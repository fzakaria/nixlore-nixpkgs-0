From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.{openssh,nfs4,samba} failing: "Network is unreachable"
Date: Sun, 12 Apr 2026 13:21:24 +0000
Message-ID: <509254.c4231589333@nixpkgs.nixlore.dev>
In-Reply-To: <509254@nixpkgs.nixlore.dev>
References: <509254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509254#issuecomment-4231589333
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect:
```
$ git bisect start
$ git bisect good
$ git bisect bad
$ git bisect run nix-build -A nixosTests.openssh
[...]
b3054f010f9d31eaf040b8961a4780d183738222 is the first bad commit
commit b3054f010f9d31eaf040b8961a4780d183738222
Merge: 5e63c4495895 5620d245adf0
Author: K900 <me@0upti.me>
Date:   Wed Apr 8 05:08:43 2026 +0000

    Enable systemd stage 1 by default (#435781)

 .../manual/administration/boot-problems.section.md |  52 +++++++---
 .../installing-from-other-distro.section.md        |   9 +-
 nixos/doc/manual/redirects.json                    |   3 +
 nixos/doc/manual/release-notes/rl-2605.section.md  |  10 ++
 nixos/modules/config/users-groups.nix              |  10 ++
 nixos/modules/services/system/dbus.nix             |  21 +++-
 nixos/modules/system/boot/luksroot.nix             |   1 -
 nixos/modules/system/boot/stage-1.nix              |   4 +
 nixos/modules/system/boot/systemd/initrd.nix       |  88 ++++++++++-------
 nixos/release-combined.nix                         |  20 ++++
 nixos/tests/all-tests.nix                          |  22 +++--
 nixos/tests/boot-stage1.nix                        |   5 +
 nixos/tests/boot-stage2.nix                        |   3 +
 nixos/tests/ec2.nix                                |  10 +-
 nixos/tests/envfs.nix                              |   2 +-
 nixos/tests/hibernate.nix                          |   2 +-
 nixos/tests/initrd-luks-empty-passphrase.nix       |   8 +-
 nixos/tests/initrd-network-openvpn/default.nix     |   2 +-
 nixos/tests/initrd-network-ssh/default.nix         |   3 +
 nixos/tests/initrd-network.nix                     |   3 +
 nixos/tests/initrd-secrets-changing.nix            |  21 ++--
 nixos/tests/initrd-secrets.nix                     |  15 +--
 nixos/tests/installer-systemd-stage-1.nix          |  52 ----------
 nixos/tests/installer.nix                          |  34 +++++--
 nixos/tests/iscsi-multipath-root.nix               |   1 +
 nixos/tests/iscsi-root.nix                         |   2 +
 nixos/tests/luks.nix                               |   4 +
 nixos/tests/non-default-filesystems.nix            | 108 +++++++++++----------
 nixos/tests/predictable-interface-names.nix        |  26 ++---
 nixos/tests/qemu-vm-external-disk-image.nix        |   2 +-
 nixos/tests/swap-partition.nix                     |  47 ++++-----
 nixos/tests/swap-random-encryption.nix             |  49 +++++-----
 nixos/tests/systemd-shutdown.nix                   |   2 -
 33 files changed, 380 insertions(+), 261 deletions(-)
 delete mode 100644 nixos/tests/installer-systemd-stage-1.nix
bisect found first bad commit
```
https://github.com/NixOS/nixpkgs/pull/435781
