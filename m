From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kvmfr: install modules through modules_install
Date: Thu, 22 Oct 2026 16:45:07 +0000
Message-ID: <576593.rc4351028305@nixpkgs.nixlore.dev>
In-Reply-To: <576593.rc4345900138@nixpkgs.nixlore.dev>
References: <576593@nixpkgs.nixlore.dev> <576593.rc4345900138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576593#discussion_r4351028305
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
> @@ -21,11 +21,18 @@ stdenv.mkDerivation {
>    makeFlags = kernelModuleMakeFlags ++ [
>      "KVER=${kernel.modDirVersion}"
>      "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=${placeholder "out"}"
> +    "INSTALL_MOD_DIR=kernel/drivers/misc"
> +    "DEPMOD=true"

Doesnt work?

```log
make: Entering directory '/nix/store/dcih7mk32wv6g6f82l8lp54c7gv2w4ih-linux-7.3-dev/lib/modules/7.3.0/build'
make[1]: Entering directory '/build/source/module'
mkdir: cannot create directory '/lib': Permission denied
  INSTALL /lib/modules/7.3.0/updates/kvmfr.ko
cp: cannot create regular file '/lib/modules/7.3.0/updates/kvmfr.ko': No such file or directory
make[3]: *** [/nix/store/dcih7mk32wv6g6f82l8lp54c7gv2w4ih-linux-7.3-dev/lib/modules/7.3.0/source/scripts/Makefile.modinst:123: /lib/modules/7.3.0/updates/kvmfr.ko] Error 1
make[2]: *** [/nix/store/dcih7mk32wv6g6f82l8lp54c7gv2w4ih-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:2135: modules_install] Error 2
make[1]: *** [/nix/store/dcih7mk32wv6g6f82l8lp54c7gv2w4ih-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [/nix/store/dcih7mk32wv6g6f82l8lp54c7gv2w4ih-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:248: __sub-make] Error 2
make: Leaving directory '/nix/store/dcih7mk32wv6g6f82l8lp54c7gv2w4ih-linux-7.3-dev/lib/modules/7.3.0/build'
```
