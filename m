From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.skytemple-rust: cleanup
Date: Sun, 01 Feb 2026 09:44:06 +0000
Message-ID: <485880.patch.54bca949c029@nixpkgs.nixlore.dev>
In-Reply-To: <485880@nixpkgs.nixlore.dev>
References: <485880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485880/commits/54bca949c02977b9e2e39cdc41bbe69a6e6b7dc5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skytemple-rust/default.nix | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/skytemple-rust/default.nix b/pkgs/development/python-modules/skytemple-rust/default.nix
index 5bbb8c5eb498..aee9d1b0aaca 100644
--- a/pkgs/development/python-modules/skytemple-rust/default.nix
+++ b/pkgs/development/python-modules/skytemple-rust/default.nix
@@ -1,17 +1,21 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  cargo,
   fetchFromGitHub,
-  libiconv,
+
+  # build-system
+  setuptools-rust,
+
+  # nativeBuildInputs
+  cargo,
   rustPlatform,
   rustc,
-  setuptools-rust,
+
+  # dependencies
   range-typed-integers,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "skytemple-rust";
   version = "1.8.5";
   pyproject = true;
@@ -19,35 +23,38 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "SkyTemple";
     repo = "skytemple-rust";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-yJ78P00h4SITVuDnIh5IIlWkoed/VtIw3NB8ETB95bk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-9OgUuuMuo2l4YsZMhBZJBqKqbNwj1W4yidoogjcNgm8=";
   };
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
+  env.GETTEXT_SYSTEM = true;
+
+  build-system = [
+    setuptools-rust
   ];
+
   nativeBuildInputs = [
-    setuptools-rust
-    rustPlatform.cargoSetupHook
     cargo
+    rustPlatform.cargoSetupHook
     rustc
   ];
-  propagatedBuildInputs = [ range-typed-integers ];
 
-  GETTEXT_SYSTEM = true;
+  dependencies = [
+    range-typed-integers
+  ];
 
   doCheck = false; # tests for this package are in skytemple-files package
   pythonImportsCheck = [ "skytemple_rust" ];
 
   meta = {
-    homepage = "https://github.com/SkyTemple/skytemple-rust";
     description = "Binary Rust extensions for SkyTemple";
+    homepage = "https://github.com/SkyTemple/skytemple-rust";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ marius851000 ];
   };
-}
+})
