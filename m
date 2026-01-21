From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois.postula@fslabs.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] nominal-streaming: add OpenSSL support
Date: Wed, 21 Jan 2026 15:38:26 +0000
Message-ID: <482317.patch.2877d185acd6@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/2877d185acd6f14e2e55ad993834d0fdd627afc4
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nominal-streaming/default.nix          | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nominal-streaming/default.nix b/pkgs/development/python-modules/nominal-streaming/default.nix
index 31b9cc5ebeed..4811baca88e3 100644
--- a/pkgs/development/python-modules/nominal-streaming/default.nix
+++ b/pkgs/development/python-modules/nominal-streaming/default.nix
@@ -7,6 +7,7 @@
   rustPlatform,
   setuptools,
   typing-extensions,
+  openssl,
   uv,
 }:
 let
@@ -36,6 +37,11 @@ buildPythonPackage rec {
     runHook postPatch
   '';
 
+  env = {
+    CARGO_TARGET_DIR = "target";
+    OPENSSL_NO_VENDOR = "1";
+  };
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     patches = 
@@ -65,7 +71,7 @@ buildPythonPackage rec {
     maturinBuildHook
   ]);
 
-  buildInputs = [ ];
+  buildInputs = [ openssl ];
 
   dependencies = [
     python-dateutil
