From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frei0r: 2.5.1 -> 3.1.3
Date: Fri, 22 May 2026 14:31:55 +0000
Message-ID: <523055.patch.fe8b62c4c055@nixpkgs.nixlore.dev>
In-Reply-To: <523055@nixpkgs.nixlore.dev>
References: <523055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523055/commits/fe8b62c4c05500723d359de1d00f29ad0bca0c72
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/fr/frei0r/package.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frei0r/package.nix b/pkgs/by-name/fr/frei0r/package.nix
index 586010b65ecd..a6b17e6363c8 100644
--- a/pkgs/by-name/fr/frei0r/package.nix
+++ b/pkgs/by-name/fr/frei0r/package.nix
@@ -7,21 +7,27 @@
   cmake,
   opencv,
   pkg-config,
+  gavl,
   cudaSupport ? config.cudaSupport,
   cudaPackages,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frei0r-plugins";
-  version = "2.5.1";
+  version = "3.1.3";
 
   src = fetchFromGitHub {
     owner = "dyne";
     repo = "frei0r";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3gUWvO5izOrJt+XwcNBNiLfu+iMqo4nuPbx++TYzao0=";
+    hash = "sha256-D00sxSTnv4oqxhKYKayJPs5uWYW4HosEp2StuCVmGFY=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -30,22 +36,36 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     opencv
   ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) gavl
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_cudart
     cudaPackages.cuda_nvcc
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "WITHOUT_GAVL" stdenv.hostPlatform.isDarwin)
+    (lib.cmakeFeature "FREI0R_VERSION" finalAttrs.version)
+  ];
+
+  doCheck = true;
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     for f in $out/lib/frei0r-1/*.so* ; do
       ln -s $f "''${f%.*}.dylib"
     done
   '';
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     homepage = "https://frei0r.dyne.org";
     description = "Minimalist, cross-platform, shared video plugins";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.christoph-heiss ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "frei0r" ];
   };
 })
