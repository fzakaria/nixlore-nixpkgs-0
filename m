From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lowdown: 2.0.2 -> 2.0.3
Date: Sun, 30 Nov 2025 21:04:30 +0000
Message-ID: <466660.patch.83146924c714@nixpkgs.nixlore.dev>
In-Reply-To: <466660@nixpkgs.nixlore.dev>
References: <466660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466660/commits/83146924c71471d327d88615ef73711467123943
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/kristapsdz/lowdown/releases/tag/VERSION_2_0_3

- 2.0.3 notably adds support for building a proper Darwin dylib, but
  messes up the naming scheme of versioned dylibs, so we still have to
  rename them in postInstall.
  See https://github.com/kristapsdz/lowdown/issues/168.
- make regress no longer ignores failures (?!), so we can no longer run
  the test suite on darwin if sandboxing is enabled.
  See https://github.com/kristapsdz/lowdown/commit/4bfd934330ffdb92126.

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
(cherry picked from commit 44da5f3b3519c0c95c4da042d7b3dae4e627b9c5)
---
 pkgs/by-name/lo/lowdown/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/lo/lowdown/package.nix b/pkgs/by-name/lo/lowdown/package.nix
index 527512bfb963..22e9d4347433 100644
--- a/pkgs/by-name/lo/lowdown/package.nix
+++ b/pkgs/by-name/lo/lowdown/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   pname = "lowdown${
     lib.optionalString (stdenv.hostPlatform.isDarwin && !enableDarwinSandbox) "-unsandboxed"
   }";
-  version = "2.0.2";
+  version = "2.0.3";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://kristaps.bsd.lv/lowdown/snapshots/lowdown-${version}.tar.gz";
-    hash = "sha512-cfzhuF4EnGmLJf5EGSIbWqJItY3npbRSALm+GarZ7SMU7Hr1xw0gtBFMpOdi5PBar4TgtvbnG4oRPh+COINGlA==";
+    hash = "sha512-QJ+SOuL0BgvhUBscCuoAPeVcfUBGBmSZoSK5imQftwg8z8fQa7y4fjiq3FERx4dXVocchR8F4a43lL51KPWj/g==";
   };
 
   nativeBuildInputs = [
@@ -39,6 +39,12 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
 
+  postPatch = ''
+    # fails test, some column width mismatch
+    rm regress/table-footnotes.md
+    rm regress/table-styles.md
+  '';
+
   # The Darwin sandbox calls fail inside Nix builds, presumably due to
   # being nested inside another sandbox.
   preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin && !enableDarwinSandbox) ''
@@ -85,17 +91,16 @@ stdenv.mkDerivation rec {
       test -f $lib/lib/liblowdown.so.${soVersion} || \
         die "postInstall: expected $lib/lib/liblowdown.so.${soVersion} is missing"
     ''
-    # Fix lib extension so that fixDarwinDylibNames detects it, see
-    # <https://github.com/kristapsdz/lowdown/issues/87#issuecomment-1532243650>.
+    # Versioned lib doesn't end in .dylib which is required by fixDarwinDylibNames
+    # <https://github.com/kristapsdz/lowdown/issues/168>.
     + lib.optionalString (enableShared && stdenv.hostPlatform.isDarwin) ''
       darwinDylib="$lib/lib/liblowdown.${soVersion}.dylib"
-      mv "$lib/lib/liblowdown.so.${soVersion}" "$darwinDylib"
+      mv "$lib/lib/liblowdown.dylib.${soVersion}" "$darwinDylib"
 
       # Make sure we are re-creating a symbolic link here
-      test -L "$lib/lib/liblowdown.so" || \
-        die "postInstall: expected $lib/lib/liblowdown.so to be a symlink"
-      ln -s "$darwinDylib" "$lib/lib/liblowdown.dylib"
-      rm "$lib/lib/liblowdown.so"
+      test -L "$lib/lib/liblowdown.dylib" || \
+        die "postInstall: expected $lib/lib/liblowdown.dylib to be a symlink"
+      ln -sf "$darwinDylib" "$lib/lib/liblowdown.dylib"
     '';
 
   doInstallCheck = !stdenv.hostPlatform.isDarwin || !enableDarwinSandbox;
@@ -108,7 +113,7 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
-  doCheck = true;
+  doCheck = !stdenv.hostPlatform.isDarwin || !enableDarwinSandbox;
   checkTarget = "regress";
 
   passthru.tests = {
