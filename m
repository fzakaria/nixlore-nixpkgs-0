From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gilknocker: cleanup, fix
Date: Tue, 15 Sep 2026 13:18:52 +0000
Message-ID: <563581.patch.c89cbb7addf8@nixpkgs.nixlore.dev>
In-Reply-To: <563581@nixpkgs.nixlore.dev>
References: <563581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563581/commits/c89cbb7addf84e4d2e139ab4b6109d255f7246e0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gilknocker/default.nix     | 48 +++++++++++--------
 1 file changed, 28 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/gilknocker/default.nix b/pkgs/development/python-modules/gilknocker/default.nix
index 425fd25c40ef..6b733d96efed 100644
--- a/pkgs/development/python-modules/gilknocker/default.nix
+++ b/pkgs/development/python-modules/gilknocker/default.nix
@@ -3,12 +3,13 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  rustPlatform,
   pythonAtLeast,
 
-  # build-system
+  # nativeBuildInputs
   pkg-config,
+  pyprojectVersionPatchHook,
   rustc,
-  rustPlatform,
 
   # tests
   numpy,
@@ -17,38 +18,44 @@
   pytest-rerunfailures,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gilknocker";
   version = "0.4.2-post3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "milesgranger";
     repo = "gilknocker";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GSybOILOP0lwxUPB9a8whQvEPS7OdeHcm0pxky7gwkg=";
   };
 
+  # Fixes:
+  #   The 'gilknocker' derivation has version '0.4.2-post3' but .dist-info/METADATA specifies version '0.4.2'
+  #
+  # `pyprojectVersionPatchHook` does not work as the version is derived from `Cargo.toml`
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail \
+        'version = "0.4.2"' \
+        'version = "${finalAttrs.version}"'
+  '';
+
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-C3rxqmZMSc6SC8bU5VB61x8Xk/crD3o7Nr1xvzv7uqI=";
   };
 
-  nativeBuildInputs =
-    with rustPlatform;
-    [
-      cargoSetupHook
-      maturinBuildHook
-    ]
-    ++ [
-      pkg-config
-      rustc
-    ];
-
-  pythonImportsCheck = [
-    "gilknocker"
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
   ];
 
+  pythonImportsCheck = [ "gilknocker" ];
+
   nativeCheckInputs = [
     numpy
     pytestCheckHook
@@ -71,6 +78,7 @@ buildPythonPackage rec {
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # depends on an empirically-derived threshold that fails on fast and slow machines.
     # https://github.com/milesgranger/gilknocker/issues/36
+    "test_knockknock_busy"
     "test_knockknock_some_gil"
   ];
 
@@ -79,11 +87,11 @@ buildPythonPackage rec {
   meta = {
     description = "Knock on the Python GIL, determine how busy it is";
     homepage = "https://github.com/milesgranger/gilknocker";
-    changelog = "https://github.com/milesgranger/gilknocker/releases/tag/v${version}";
+    changelog = "https://github.com/milesgranger/gilknocker/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       mit
       unlicense
     ];
     maintainers = with lib.maintainers; [ daspk04 ];
   };
-}
+})
