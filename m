From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.e1000e: remove
Date: Sun, 30 Aug 2026 03:54:14 +0000
Message-ID: <557898.patch.87e4c6982f32@nixpkgs.nixlore.dev>
In-Reply-To: <557898@nixpkgs.nixlore.dev>
References: <557898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557898/commits/87e4c6982f32aa0ba3afe77d9fb77ff8cd33db1b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kernels older than 4.10 were removed a while ago
---
 pkgs/os-specific/linux/e1000e/default.nix | 42 -----------------------
 pkgs/top-level/linux-kernels.nix          |  6 ----
 2 files changed, 48 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/e1000e/default.nix

diff --git a/pkgs/os-specific/linux/e1000e/default.nix b/pkgs/os-specific/linux/e1000e/default.nix
deleted file mode 100644
index 92cfc49454e1..000000000000
--- a/pkgs/os-specific/linux/e1000e/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  kernel,
-}:
-
-assert lib.versionOlder kernel.version "4.10";
-
-stdenv.mkDerivation rec {
-  name = "e1000e-${version}-${kernel.version}";
-  version = "3.8.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/e1000/e1000e-${version}.tar.gz";
-    sha256 = "1q8dbqh14c7r15q6k6iv5k0d6xpi74i71d5r54py60gr099m2ha4";
-  };
-
-  hardeningDisable = [ "pic" ];
-
-  configurePhase = ''
-    cd src
-    kernel_version=${kernel.modDirVersion}
-    substituteInPlace common.mk \
-      --replace "/lib/modules" "${kernel.dev}/lib/modules"
-    export makeFlags="BUILD_KERNEL=$kernel_version"
-  '';
-
-  installPhase = ''
-    install -v -D -m 644 e1000e.ko "$out/lib/modules/$kernel_version/kernel/drivers/net/e1000e/e1000e.ko"
-  '';
-
-  dontStrip = true;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Linux kernel drivers for Intel Ethernet adapters and LOMs (LAN On Motherboard)";
-    homepage = "http://e1000.sf.net/";
-    license = lib.licenses.gpl2Only;
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index adeb82a2914a..9f245cb649db 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -357,12 +357,6 @@ in
 
         hyperv-daemons = callPackage ../os-specific/linux/hyperv-daemons { };
 
-        e1000e =
-          if lib.versionOlder kernel.version "4.10" then
-            callPackage ../os-specific/linux/e1000e { }
-          else
-            null;
-
         iio-utils =
           if lib.versionAtLeast kernel.version "4.1" then
             callPackage ../os-specific/linux/iio-utils { }
