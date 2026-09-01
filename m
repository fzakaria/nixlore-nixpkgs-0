From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyvips: modernize
Date: Tue, 01 Sep 2026 11:14:47 +0000
Message-ID: <558759.patch.84d635a8e0f9@nixpkgs.nixlore.dev>
In-Reply-To: <558759@nixpkgs.nixlore.dev>
References: <558759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558759/commits/84d635a8e0f9dbe5b2f7e9f16fc9b6ddb75ebcae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to finalAttrs
- update ordering
---
 .../python-modules/pyvips/default.nix         | 40 +++++++++----------
 1 file changed, 18 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
index ac2be8c139f1..28f6558e306a 100644
--- a/pkgs/development/python-modules/pyvips/default.nix
+++ b/pkgs/development/python-modules/pyvips/default.nix
@@ -12,7 +12,7 @@
   vips,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyvips";
   version = "3.2.0";
   pyproject = true;
@@ -20,24 +20,30 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "libvips";
     repo = "pyvips";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-N98UR6WC9ICQyBuAVejR8yrzZEBaE92EO7jY65SnaKg=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
+  postPatch = ''
+    substituteInPlace pyvips/__init__.py \
+      --replace 'libvips.so.42' '${lib.getLib vips}/lib/libvips${stdenv.hostPlatform.extensions.sharedLibrary}' \
+      --replace 'libvips.42.dylib' '${lib.getLib vips}/lib/libvips${stdenv.hostPlatform.extensions.sharedLibrary}' \
+      --replace 'libgobject-2.0.so.0' '${glib.out}/lib/libgobject-2.0${stdenv.hostPlatform.extensions.sharedLibrary}' \
+      --replace 'libgobject-2.0.dylib' '${glib.out}/lib/libgobject-2.0${stdenv.hostPlatform.extensions.sharedLibrary}'
+  '';
+
+  build-system = [
+    pkgconfig
+    setuptools
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     glib
     vips
   ];
 
-  build-system = [
-    pkgconfig
-    setuptools
-  ];
-
   dependencies = [ cffi ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
@@ -46,14 +52,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  postPatch = ''
-    substituteInPlace pyvips/__init__.py \
-      --replace 'libvips.so.42' '${lib.getLib vips}/lib/libvips${stdenv.hostPlatform.extensions.sharedLibrary}' \
-      --replace 'libvips.42.dylib' '${lib.getLib vips}/lib/libvips${stdenv.hostPlatform.extensions.sharedLibrary}' \
-      --replace 'libgobject-2.0.so.0' '${glib.out}/lib/libgobject-2.0${stdenv.hostPlatform.extensions.sharedLibrary}' \
-      --replace 'libgobject-2.0.dylib' '${glib.out}/lib/libgobject-2.0${stdenv.hostPlatform.extensions.sharedLibrary}'
-  '';
-
   disabledTests = [
     # flaky due to a race condition
     # https://github.com/libvips/pyvips/issues/566
@@ -69,10 +67,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python wrapper for libvips";
     homepage = "https://github.com/libvips/pyvips";
-    changelog = "https://github.com/libvips/pyvips/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/libvips/pyvips/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      anthonyroussel
-    ];
+    maintainers = with lib.maintainers; [ anthonyroussel ];
   };
-}
+})
