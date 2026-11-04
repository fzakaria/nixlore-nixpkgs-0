From: "luvvlyjude" <luvvlyjude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Wed, 04 Nov 2026 04:36:06 +0000
Message-ID: <578004.rc4463631149@nixpkgs.nixlore.dev>
In-Reply-To: <578004.patch.f8041e1fe4c6@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev> <578004.patch.f8041e1fe4c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004#discussion_r4463631149
X-GitHub-Login: luvvlyjude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
> @@ -31,9 +32,10 @@ stdenv.mkDerivation rec {
>    makeFlags = kernelModuleMakeFlags ++ [
>      "TARGET=${kernel.modDirVersion}"
>      "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
> -    "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
>    ];
>  
> +  kernelModuleInstallDir = "kernel/drivers/hwmon";

```suggestion
```

Build fails on [622ec2f](https://github.com/NixOS/nixpkgs/pull/578004/changes/622ec2f12e2eb917db15af7ff30d64a13a87dd0a) with `linuxPackages_latest` (7.3.0) using `aggregateModules` (`boot.extraModulePackages` method) because of conflicting subpaths.

```
$ nix build --impure --expr '
  let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/622ec2f12e2eb917db15af7ff30d64a13a87dd0a.tar.gz") { };
  in
  pkgs.aggregateModules [
    (pkgs.lib.getOutput "modules" pkgs.linuxPackages_latest.kernel)
    (pkgs.linuxPackages_latest.it87)
  ]
'
error: Cannot build '/nix/store/ban7bcr4zyrvwr6n28lnnd4rv99igddl-kernel-modules.drv'.
       Reason: builder failed with exit code 25.
       Output paths:
         /nix/store/ykfpk3gfgc91pmw60camj5p3qd0ydz9w-kernel-modules
       Last 6 log lines:
       > structuredAttrs is enabled
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/64s84jsfxvb0c7q2579d9qxyiwj1x7w6-it87-unstable-2026-08-25-7.3/lib/modules/7.3.0/kernel/drivers/hwmon/it87.ko.xz' and
       >   `/nix/store/k8hrshiz67dkcpl09niv370lyb6fdyxj-linux-7.3-modules/lib/modules/7.3.0/kernel/drivers/hwmon/it87.ko.xz'
```

The hook's default, `updates`, builds and the custom module loads successfully.

```
$ nix build --impure --expr '
  let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/622ec2f12e2eb917db15af7ff30d64a13a87dd0a.tar.gz") { };
  in
  pkgs.aggregateModules [
    (pkgs.lib.getOutput "modules" pkgs.linuxPackages_latest.kernel)
    (pkgs.linuxPackages_latest.it87.overrideAttrs { kernelModuleInstallDir = "updates"; })
  ]
'
$ modprobe --show-depends -d ./result -S 7.3.0 it87
insmod ./result/lib/modules/7.3.0/kernel/drivers/hwmon/hwmon-vid.ko.xz
insmod ./result/lib/modules/7.3.0/updates/it87.ko.xz
```

Because this module replaces an in-tree module (it87), it needs to be installed to a directory with higher priority for `depmod` like the hook's default, `updates`. If it is installed to a non-conflicting path, like `drivers/hwmon`, the build will succeed but `depmod` ties it with the in-tree module and picks one inconsistently (see [my review on #576605](https://github.com/NixOS/nixpkgs/pull/576605#pullrequestreview-5762945365)).

The origin of this path is upstream's Makefile, which overwrites the existing in-tree module in place. This isn't possible in the Nix store.

> Commands and reasoning assisted by Claude Code (Opus 5.5). I ran the tests and wrote this entire comment myself.
