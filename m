From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonschema-rs: add aws-lc
Date: Fri, 13 Nov 2026 19:59:13 +0000
Message-ID: <587819.patch.9d71460b888a@nixpkgs.nixlore.dev>
In-Reply-To: <587819@nixpkgs.nixlore.dev>
References: <587819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587819/commits/9d71460b888a3ed960982e8a4a2c2368588a3ae0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonschema-rs/default.nix        | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-rs/default.nix b/pkgs/development/python-modules/jsonschema-rs/default.nix
index e735ec66a3bd..4f6f4d944d68 100644
--- a/pkgs/development/python-modules/jsonschema-rs/default.nix
+++ b/pkgs/development/python-modules/jsonschema-rs/default.nix
@@ -1,10 +1,12 @@
 {
+  lib,
+  aws-lc,
   buildPythonPackage,
   cacert,
   fetchPypi,
   hypothesis,
-  lib,
   nix-update-script,
+  pkg-config,
   pytestCheckHook,
   rustPlatform,
 }:
@@ -27,11 +29,14 @@ buildPythonPackage rec {
     hash = "sha256-zfV64UD6hbU5qfpecnlt7Q0kXP9KLQtMTdiNcXy9hOw=";
   };
 
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [ aws-lc ];
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
