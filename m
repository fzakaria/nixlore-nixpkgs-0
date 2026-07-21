From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.14.4 -> 0.17.5
Date: Tue, 21 Jul 2026 12:53:39 +0000
Message-ID: <544209.patch.1dac0f367bfc@nixpkgs.nixlore.dev>
In-Reply-To: <544209@nixpkgs.nixlore.dev>
References: <544209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544209/commits/1dac0f367bfc96101f0b2185caa56f49cbb37b66
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/basicswap/basicswap/compare/v0.14.4...v0.17.5
Changelog: https://github.com/basicswap/basicswap/blob/v0.17.5/doc/release-notes.md#0175
See also: https://github.com/basicswap/basicswap/releases/tag/v0.17.5

Makes dependencies consistent with upstream again:
- Use correct fork of `coincurve`/`secp256k1`
- Remove protobuf and sqlalchemy as they [are not used upstream anymore](https://github.com/basicswap/basicswap/blob/b745466105dc2fa5e40b34c59c320f07f6687913/doc/release-notes.md?plain=1#L394-L401)
- Remove mnemonic as it is [vendored upstream](https://github.com/basicswap/basicswap/blob/b745466105dc2fa5e40b34c59c320f07f6687913/doc/release-notes.md?plain=1#L402)

Related to: #541099
Supersedes: #508715
---
 pkgs/by-name/ba/basicswap/package.nix | 34 +++++++++++----------------
 1 file changed, 14 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index 16c64b72be6e..8a8d825184d9 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -12,9 +12,9 @@
 }:
 
 let
-  secp256k1_anonswap = secp256k1.overrideAttrs (old: {
+  secp256k1_basicswap = secp256k1.overrideAttrs (old: {
     src = fetchFromGitHub {
-      owner = "tecnovert";
+      owner = "basicswap";
       repo = "secp256k1";
       rev = "fd8b63ccf8bcb48358a42c456f34e2488a55a688";
       hash = "sha256-/bmKZRBBjirI4YqRKfzoxdAt6UVoWHmrNQQHX7l+eH8=";
@@ -27,24 +27,20 @@ let
       "--enable-module-ecdsaotves"
     ];
   });
-  coincurve-anonswap =
+  coincurve-basicswap =
     (python3Packages.coincurve.override {
-      secp256k1 = secp256k1_anonswap;
+      secp256k1 = secp256k1_basicswap;
     }).overrideAttrs
-      (old: {
+      {
+        version = "21.0.3";
         src = fetchFromGitHub {
-          owner = "tecnovert";
+          owner = "basicswap";
           repo = "coincurve";
-          rev = "932366c9d4d8e487162b5c1b2a2d9693e24e0483";
-          hash = "sha256-zOekPmP1zR/S+zxq/7OrEz24k8SInlsB+wJ8kPlmqe4=";
+          tag = "basicswap_v0.3";
+          hash = "sha256-lSEdwV7jhYa5ERHEVDuLA84JGGVsbvVoOqSRXU5AbCE=";
         };
         patches = [ ];
-        preCheck = ''
-          rm -rf src/coincurve
-          # don't run benchmark tests
-          rm tests/test_bench.py
-        '';
-      });
+      };
   bindir = linkFarm "bindir" (
     lib.mapAttrs (_: p: "${lib.getBin p}/bin") {
       particl = particl-core;
@@ -58,14 +54,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "basicswap";
-  version = "0.14.4";
+  version = "0.17.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UhuBTbGULImqRSsbg0QNb3yvnN7rnSzycweDLbqrW+8=";
+    hash = "sha256-ezBBe3ubLM1q99+sFfXg0iW9YUfbT4v3H6wG0J2fmTQ=";
   };
 
   postPatch = ''
@@ -80,16 +76,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3Packages; [
-    coincurve-anonswap
+    coincurve-basicswap
     wheel
     pyzmq
-    protobuf
-    sqlalchemy_1_4
     python-gnupg
     jinja2
     pycryptodome
     pysocks
-    mnemonic
+    websocket-client
   ];
 
   postInstall = ''
