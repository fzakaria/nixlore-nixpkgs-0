From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Mon, 02 Nov 2026 07:56:37 +0000
Message-ID: <576266.c6572019003@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6572019003
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While waiting I was able to create a working overlay. Maybe someone else also wants to use it while we wait for the PR's to get merged (and reach the channels). Below you find the overlay for tuxedo-drivers. I'm not using tuxedo-rs so thats left out.

Overlay
```nix
# overlay.nix
_final: prev: {
  kernelPackagesExtensions = prev.kernelPackagesExtensions ++ [
    (lpself: lpsuper: {
      tuxedo-drivers = lpself.callPackage ../pkgs/tuxedo-drivers.nix { };
    })
  ];
}
```
```nix
# tuxedo-drivers.nix
{
  lib,
  stdenv,
  fetchFromGitLab,
  kernel,
  kernelModuleMakeFlags,
  kmod,
  pahole,
  gitUpdater,
  udevCheckHook,
  bash,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "tuxedo-drivers-${kernel.version}";
  version = "4.25.0";

  src = fetchFromGitLab {
    group = "tuxedocomputers";
    owner = "development/packages";
    repo = "tuxedo-drivers";
    rev = "v${finalAttrs.version}";
    hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
  };

  patches = [ ./no-cp-usr.patch ];

  postInstall = ''
    substituteInPlace files/usr/lib/udev/rules.d/* \
      --replace-quiet "/bin/bash" "${lib.getExe bash}" \
      --replace-quiet "/bin/sh" "${lib.getExe bash}"

    install -Dm0644 \
      -t "$out/etc/udev/rules.d" \
      files/usr/lib/udev/rules.d/*
  '';

  buildInputs = [ pahole ];
  nativeBuildInputs = [
    kmod
    udevCheckHook
  ]
  ++ kernel.moduleBuildDependencies;

  makeFlags = kernelModuleMakeFlags ++ [
    "KERNELRELEASE=${kernel.modDirVersion}"
    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "INSTALL_MOD_PATH=${placeholder "out"}"
  ];

  doInstallCheck = true;

  passthru.updateScript = gitUpdater {
    rev-prefix = "v";
  };

  meta = {
    broken = stdenv.hostPlatform.isAarch64 || (lib.versionOlder kernel.version "5.5");
    description = "Keyboard and hardware I/O driver for TUXEDO Computers laptops";
    homepage = "https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers";
    license = lib.licenses.gpl2Plus;
    longDescription = ''
      Drivers for several platform devices for TUXEDO notebooks:
      - Driver for Fn-keys
      - SysFS control of brightness/color/mode for most TUXEDO keyboards
      - Hardware I/O driver for TUXEDO Control Center

      Can be used with the "hardware.tuxedo-drivers" NixOS module.
    '';
    maintainers = with lib.maintainers; [
      aprl
      blanky0230
      keksgesicht
      XBagon
      wetisobe
    ];
    platforms = lib.platforms.linux;
  };
})
```
```
# no-cp-usr.patch
diff --git a/Makefile b/Makefile
index 757393e..33df020 100644
--- a/Makefile
+++ b/Makefile
@@ -23,14 +23,13 @@
 KDIR := /lib/modules/$(shell uname -r)/build
 
 all:
-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules
+	$(MAKE) -C $(KDIR) M=$(PWD) modules
 
 install: all
-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules_install
-	cp -r usr /
+	$(MAKE) -C $(KDIR) M=$(PWD) modules_install
 
 clean:
-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) clean
+	$(MAKE) -C $(KDIR) M=$(PWD) clean
 	rm -rf build/

```
Make sure to include an empy last line in no-cp-usr.patch.
