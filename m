From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.cbor2: 5.8.0 -> 6.1.3
Date: Mon, 13 Jul 2026 09:37:15 +0000
Message-ID: <541370.patch.6cfc5963a469@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/6cfc5963a469446cf7d0a83c044d4b00ed83f689
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agronholm/cbor2/releases/tag/6.1.3
---
 .../python-modules/cbor2/default.nix          | 42 +++++++++++++++----
 1 file changed, 33 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
index 2d64160724b3..fe400c474984 100644
--- a/pkgs/development/python-modules/cbor2/default.nix
+++ b/pkgs/development/python-modules/cbor2/default.nix
@@ -1,28 +1,52 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  cargo,
+  fetchFromGitHub,
   hypothesis,
   pytest-cov-stub,
   pytestCheckHook,
-  setuptools-scm,
+  rustc,
+  rustPlatform,
   setuptools,
+  setuptools-rust,
+  setuptools-scm,
   withCExtensions ? true,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cbor2";
-  version = "5.8.0";
+  version = "6.1.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-sZw1/K6WiKwB73W61dsnMAwlN+tO4A7QfgXYRWoNSTE=";
+  src = fetchFromGitHub {
+    owner = "agronholm";
+    repo = "cbor2";
+    tag = finalAttrs.version;
+    hash = "sha256-DAhMoWZ820bfa7u+Mu+uqQ+ci+ibxQGwP70t4eOCHg8=";
+  };
+
+  cargoRoot = "rust";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-L9aYpPNGWf8h/NCjDwj5qper9sMSTCxPL91eIbb4hw0=";
   };
 
+  nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
+    setuptools-rust
   ];
 
   nativeCheckInputs = [
@@ -43,11 +67,11 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python CBOR (de)serializer with extensive tag support";
-    changelog = "https://github.com/agronholm/cbor2/releases/tag/${version}";
+    changelog = "https://github.com/agronholm/cbor2/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/agronholm/cbor2";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "cbor2";
 
   };
-}
+})
