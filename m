From: "luvvlyjude" <luvvlyjude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.it87: install module through modules_install
Date: Wed, 04 Nov 2026 03:47:39 +0000
Message-ID: <576605.rc4463351781@nixpkgs.nixlore.dev>
In-Reply-To: <576605.patch.c580af99fe6a@nixpkgs.nixlore.dev>
References: <576605@nixpkgs.nixlore.dev> <576605.patch.c580af99fe6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576605#discussion_r4463351781
X-GitHub-Login: luvvlyjude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104034739.id325PviPChcAfzivSN7aFgCFR8r-rXKABU8FtzJbSM@z>

> diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
> @@ -31,7 +31,16 @@ stdenv.mkDerivation rec {
>    makeFlags = kernelModuleMakeFlags ++ [
>      "TARGET=${kernel.modDirVersion}"
>      "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
> -    "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
> +    "MODDESTDIR=${placeholder "out"}"
> +    "INSTALL_MOD_PATH=${placeholder "out"}"
> +    "INSTALL_MOD_DIR=drivers/hwmon"

```suggestion
    "INSTALL_MOD_DIR=updates"
```
Non-blocking: this PR's `drivers/hwmon` and the in-tree `kernel/drivers/hwmon` locations both have the same `depmod` priority. `depmod` keeps whichever module is found first in an unsorted `readdir()` (kmod `tools/depmod.c`), so which it87 module gets loaded ends up varying between builds.

At fd4ec34 the patched module is successfully loaded, but with the same flags on [`885ba4d`](https://github.com/NixOS/nixpkgs/commit/885ba4d038f10c3d17d7a92e8c3cc185b99c9158) the in-tree one is loaded instead.

In each of the details below the `it87.ko.xz` line shows which module modprobe picks. `drivers/hwmon/` and `updates/` are both the correct patched module, `kernel/drivers/hwmon/` is the in-tree unpatched one.

fd4ec34 (6.18.57 and 7.3.0): patched module
```
$ nix build --impure --expr '
  let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/fd4ec34f582a6d1b2965454218b535e72f25d75c.tar.gz") { };
  in
  pkgs.aggregateModules [
    (pkgs.lib.getOutput "modules" pkgs.linuxPackages.kernel)
    pkgs.linuxPackages.it87
  ]
'

$ modprobe --show-depends -d ./result -S 6.18.57 it87
insmod ./result/lib/modules/6.18.57/kernel/drivers/hwmon/hwmon-vid.ko.xz
insmod ./result/lib/modules/6.18.57/drivers/hwmon/it87.ko.xz

$ nix build --impure --expr '
  let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/fd4ec34f582a6d1b2965454218b535e72f25d75c.tar.gz") { };
  in
  pkgs.aggregateModules [
    (pkgs.lib.getOutput "modules" pkgs.linuxPackages_latest.kernel)
    pkgs.linuxPackages_latest.it87
  ]
'

$ modprobe --show-depends -d ./result -S 7.3.0 it87
insmod ./result/lib/modules/7.3.0/kernel/drivers/hwmon/hwmon-vid.ko.xz
insmod ./result/lib/modules/7.3.0/drivers/hwmon/it87.ko.xz
```
885ba4d (7.3.0), same install flags: in-tree module
```
$ nix build --impure --expr '
  let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/885ba4d038f10c3d17d7a92e8c3cc185b99c9158.tar.gz") { };
    lp = pkgs.linuxPackages_latest;
    # the install flags from this PR
    it87 = lp.it87.overrideAttrs (old: {
      makeFlags = old.makeFlags ++ [
        "MODDESTDIR=${placeholder "out"}"
        "INSTALL_MOD_PATH=${placeholder "out"}"
        "INSTALL_MOD_DIR=drivers/hwmon"
      ];
      installTargets = [ "modules_install" ];
      installFlags = [ "-C" "${lp.kernel.dev}/lib/modules/${lp.kernel.modDirVersion}/build" "M=$(PWD)" ];
    });
  in
  pkgs.aggregateModules [ (pkgs.lib.getOutput "modules" lp.kernel) it87 ]
'

$ modprobe --show-depends -d ./result -S 7.3.0 it87
insmod ./result/lib/modules/7.3.0/kernel/drivers/hwmon/hwmon-vid.ko.xz
insmod ./result/lib/modules/7.3.0/kernel/drivers/hwmon/it87.ko.xz
```
Because `updates` has a higher priority than `built-in` in `depmod`'s search order, it always gets used.

fd4ec34 with INSTALL_MOD_DIR=updates
```
$ nix build --impure --expr '
  let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/fd4ec34f582a6d1b2965454218b535e72f25d75c.tar.gz") { };
  in
  pkgs.aggregateModules [
    (pkgs.lib.getOutput "modules" pkgs.linuxPackages_latest.kernel)
    (pkgs.linuxPackages_latest.it87.overrideAttrs (old: { makeFlags = old.makeFlags ++ [ "INSTALL_MOD_DIR=updates" ]; }))
  ]
'

$ modprobe --show-depends -d ./result -S 7.3.0 it87
insmod ./result/lib/modules/7.3.0/kernel/drivers/hwmon/hwmon-vid.ko.xz
insmod ./result/lib/modules/7.3.0/updates/it87.ko.xz
```
My board requires the patched it87 module for a chip not supported by the in-tree it87 (IT8688E) so it's important to me that the custom module is consistently picked over the in-tree one.

> Commands and reasoning assisted by Claude Code (Opus 5.5). I ran the tests and wrote the entire review myself.
