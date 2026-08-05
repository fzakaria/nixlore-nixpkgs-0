From: "iam-TJ" <iam-TJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: add MODULE_DECOMPRESS to common-config.nix"
Date: Wed, 05 Aug 2026 06:22:36 +0000
Message-ID: <549398.c5188312576@nixpkgs.nixlore.dev>
In-Reply-To: <549398@nixpkgs.nixlore.dev>
References: <549398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549398#issuecomment-5188312576
X-GitHub-Login: iam-TJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To complete the background here and capture the analysis done on Matrix:

It would make sense to convert the out-of-tree module packages from manually issuing  install-and-compress commands  to use the kernel's Kbuild  `modules_install`   target since that will ensure the module does fully match the kernel. I wonder if there's any downside or caveats for doing that or the difference is just in replacing manual `installPhase` commands with `installTargets = [  "modules_install" ]` ?

```
$ git grep -n 'modules_install' pkgs/os-specific | wc -l
32
```
Whilst there only appear to be 8 packages needing fix-ups (ignoring the non-command matches):
```
$ git grep -n '[\t ]xz '  pkgs/os-specific/
pkgs/os-specific/linux/acer-wmi-battery/default.nix:36:    find . -name '*.ko' -exec xz -f {} \;
pkgs/os-specific/linux/ena/default.nix:47:    xz $dest/ena.ko
pkgs/os-specific/linux/minimal-bootstrap/default.nix:359:        xz = callPackage ./xz {
pkgs/os-specific/linux/r8168/default.nix:53:    find ${modDestDir} -name '*.ko' -exec xz -f '{}' \;
pkgs/os-specific/linux/rtl8192eu/default.nix:40:    find ${modDestDir} -name '*.ko' -exec xz -f {} \;
pkgs/os-specific/linux/rtw88/default.nix:36:    find ${modDestDir} -name '*.ko' -exec xz -f {} \;
pkgs/os-specific/linux/rtw89/default.nix:35:    find ${modDestDir} -name '*.ko' -exec xz -f {} \;
pkgs/os-specific/linux/sysdig/default.nix:173:              xz -d $i
pkgs/os-specific/linux/sysdig/default.nix:175:              xz -9 ''${i%.xz}
pkgs/os-specific/linux/systemd/default.nix:95:  # adds bzip2, lz4, xz and zstd
pkgs/os-specific/linux/tbs/default.nix:75:    find $out/lib/modules/${kernel.modDirVersion} -name "*.ko" -exec xz {} \;
```
