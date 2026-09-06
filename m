From: =?utf-8?q?Dominik_S=C3=BC=C3=9F?= <dominik@suess.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: fix driver output path
Date: Sun, 06 Sep 2026 18:14:21 +0000
Message-ID: <560627.patch.9ab6c74e84c0@nixpkgs.nixlore.dev>
In-Reply-To: <560627@nixpkgs.nixlore.dev>
References: <560627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560627/commits/9ab6c74e84c056077dc49e561664f712ae3ce0ad
X-GitHub-Login: theSuess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$drivers is not used by NixOS and by moving the `libze_intel*` libraries to that folder, they're not correctly mapped to `/run/opengl-driver/lib` when used in `hardware.graphics.extraPackages`.
---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index 6fc4b504c471..b7147f0bb4dc 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -47,20 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "NEO_BUILD_UNVERSIONED_OCLOC" true)
   ];
 
-  outputs = [
-    "out"
-    "drivers"
-  ];
-
   # causes redefinition of _FORTIFY_SOURCE
   hardeningDisable = [ "fortify3" ];
 
   postInstall = ''
     # Avoid clash with intel-ocl
     mv $out/etc/OpenCL/vendors/intel.icd $out/etc/OpenCL/vendors/intel-neo.icd
-
-    mkdir -p $drivers/lib
-    mv -t $drivers/lib $out/lib/libze_intel*
   '';
 
   postFixup = ''
