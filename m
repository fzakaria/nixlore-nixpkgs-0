From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Thu, 29 Oct 2026 11:58:44 +0000
Message-ID: <575192.c6496032199@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6496032199
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 29\. [#576651](https://github.com/NixOS/nixpkgs/pull/576651) seems to be the fix. It's available on unstable (not yet in stable) and I successfully rebuilt my Framework 13.

Yes, that's basically the fix for it.
Here's another example in case it helps anyone.

I am using the kernel module for the Realtek Ethernet driver from unmerged PR #443168.
What you can't longer use are `cp` or `mv` of `.co` files to `$out`, otherwise no matching `.cer` file will be generated.
Likewise, I was unable to call the original `install` target or even use `make` with `modules_install` myself.

Instead, you should drop your own `installPhase` and make use of `installTargets` as well as `installFlags` (reference [install target](https://github.com/openwrt/rtl8126/blob/27721fbedc45897cf1f155f5eb44de76962a1ba8/Makefile#L208-L210)). The `makeFlags` (with imported `kernelModuleMakeFlags`) should also be extended to include the `INSTALL_MOD_PATH`.
As far as I understand, this uses the preferred method by Nix for building kernel modules and also generates a suitable `.ko.cer` file in the process.

I don't think all of my new `makeFlags` were necessary. To be on the safe side, I've provided most of the ones used in the [MAKEFILE](https://github.com/openwrt/rtl8126/blob/27721fbedc45897cf1f155f5eb44de76962a1ba8/Makefile#L141-L156).
IIRC it required `INSTALL_MOD_PATH`, plus `BASEDIR` for this specific package.

The absolute minimum required to build this kernel module looks like this:
(remember, `BASEDIR` is only specific to the MAKEFILE of this package)
```NIX
let
  modDir = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
  # …
in
{
  # …

  nativeBuildInputs = kernel.moduleBuildDependencies;

  preBuild = ''
    substituteInPlace Makefile --replace-fail "BASEDIR :=" "BASEDIR ?="
  '';

  makeFlags = kernelModuleMakeFlags ++ [
    "BASEDIR=${modDir}"
    "INSTALL_MOD_PATH=${placeholder "out"}"
  ];
  buildFlags = [ "modules" ];
  installTargets = [ "modules_install" ];
  installFlags = [
    "-C"
    "${modDir}/build"
    "M=$(PWD)"
  ];
}
```
Though you should also provide `INSTALL_MOD_STRIP=1` and `DEPMOD=true` for smaller file sizes and better cross compilation.

---

Here is the complete package:

r8126 before missing certificate
```NIX
{
  stdenv,
  lib,
  fetchFromGitHub,
  kernel,
  kernelModuleMakeFlags,
}:

# Based on unmerged NixOS/nixpkgs#443168
stdenv.mkDerivation (finalAttrs: {
  pname = "r8126";
  version = "10.016.00";

  # Use mirror[1]. The original website[2] doesn't allow non-interactive downloads.
  # Realtek 5G Ethernet LINUX driver r8126
  # [1] https://github.com/openwrt/rtl8126
  # [2] https://www.realtek.com/Download/List?cate_id=584
  src = fetchFromGitHub {
    owner = "openwrt";
    repo = "rtl8126";
    tag = finalAttrs.version;
    hash = "sha256-Smf512av6B8b5dAwOLVRelBf6goLdLqSJ0bLCf+f2b8=";
  };

  hardeningDisable = [ "pic" ];

  nativeBuildInputs = kernel.moduleBuildDependencies;

  preBuild = ''
    substituteInPlace Makefile --replace-fail "BASEDIR :=" "BASEDIR ?="
    substituteInPlace Makefile --replace-fail "modules_install" "INSTALL_MOD_PATH=$out modules_install"
  '';

  makeFlags = kernelModuleMakeFlags ++ [
    "BASEDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
  ];

  buildFlags = [ "modules" ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek
    cp r8126.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek/

    runHook postInstall
  '';
})
```
r8126 after missing certificate
```NIX
{
  stdenv,
  lib,
  fetchFromGitHub,
  kernel,
  kernelModuleMakeFlags,
}:

# Based on unmerged NixOS/nixpkgs#443168
stdenv.mkDerivation (
  finalAttrs:
  let
    modDir = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
    # Realtek's Makefile computes the install subdir via a `find` over the
    # installed module tree, which does not exist inside the build sandbox.
    driverDir = "kernel/drivers/net/ethernet/realtek";
  in
  {
    pname = "r8126";
    version = "10.016.00";

    # Use mirror[1]. The original website[2] doesn't allow non-interactive downloads.
    # Realtek 5G Ethernet LINUX driver r8126
    # [1] https://github.com/openwrt/rtl8126
    # [2] https://www.realtek.com/Download/List?cate_id=584
    src = fetchFromGitHub {
      owner = "openwrt";
      repo = "rtl8126";
      tag = finalAttrs.version;
      hash = "sha256-Smf512av6B8b5dAwOLVRelBf6goLdLqSJ0bLCf+f2b8=";
    };

    hardeningDisable = [ "pic" ];

    nativeBuildInputs = kernel.moduleBuildDependencies;

    preBuild = ''
      # allow overriding BASEDIR from the command line
      substituteInPlace Makefile --replace-fail "BASEDIR :=" "BASEDIR ?="
    '';

    makeFlags = kernelModuleMakeFlags ++ [
      "KVER=${kernel.modDirVersion}"
      # Realtek hardcoded: BASEDIR := /lib/modules/$(shell uname -r)
      "BASEDIR=${modDir}"
      "KERNELDIR=${modDir}/build"
      "RTKDIR=${driverDir}"
      # install into $out instead of the sandboxed /lib/modules tree
      "INSTALL_MOD_PATH=${placeholder "out"}"
      "INSTALL_MOD_DIR=${driverDir}"
      "INSTALL_MOD_STRIP=1"
      "DEPMOD=true"
    ];

    buildFlags = [ "modules" ];

    # leverage kernel's built-in installation mechanism for modules
    installTargets = [ "modules_install" ];

    # Realtek original `install` target:
    # ```MAKE
    # install:
    #   $(MAKE) -C $(KERNELDIR) M=$(PWD) INSTALL_MOD_DIR=$(RTKDIR) modules_install
    # ```
    installFlags = [
      "-C"
      "${modDir}/build"
      "M=$(PWD)"
      "INSTALL_MOD_DIR=${driverDir}"
    ];
  }
)
```
