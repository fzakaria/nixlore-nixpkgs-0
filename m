From: "samoht9277" <totobighouse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Added passthru test
Date: Wed, 15 Oct 2025 17:40:50 +0000
Message-ID: <452323.patch.8630dba545fc@nixpkgs.nixlore.dev>
In-Reply-To: <452323@nixpkgs.nixlore.dev>
References: <452323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452323/commits/8630dba545fcbbb38dd81bb0d19dd69729a0c833
X-GitHub-Login: samoht9277
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethrex-bin/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/et/ethrex-bin/package.nix b/pkgs/by-name/et/ethrex-bin/package.nix
index 1de9dca5d37c..374d7390e58d 100644
--- a/pkgs/by-name/et/ethrex-bin/package.nix
+++ b/pkgs/by-name/et/ethrex-bin/package.nix
@@ -4,15 +4,9 @@ let
   version = "3.0.0";
 
   urls = {
-    "x86_64-linux" = {
-      plain = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_x86_64";
-    };
-    "aarch64-linux" = {
-      plain = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_aarch64";
-    };
-    "aarch64-darwin" = {
-      plain = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-macos_aarch64";
-    };
+    "x86_64-linux".plain   = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_x86_64";
+    "aarch64-linux".plain  = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_aarch64";
+    "aarch64-darwin".plain = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-macos_aarch64";
   };
 
   hashes = {
@@ -31,7 +25,7 @@ let
   srcHash = hashes.${sys}.plain;
 
 in
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ethrex-bin";
   inherit version;
 
@@ -47,8 +41,16 @@ stdenvNoCC.mkDerivation rec {
     "$out/bin/ethrex" --version >/dev/null
   '';
 
+  passthru.tests.version = stdenvNoCC.mkDerivation {
+    name = "ethrex-version-test";
+    buildCommand = ''
+      export PATH=${finalAttrs.finalPackage}/bin:$PATH
+      ethrex --version | tee $out
+    '';
+  };
+
   meta = with lib; {
-    description = "A lightweight, performant, and modular Ethereum execution client powering next-gen L1 and L2 solutions.";
+    description = "Ethereum execution client (official prebuilt binary)";
     homepage = "https://ethrex.xyz/";
     license = licenses.asl20;
     mainProgram = "ethrex";
@@ -57,4 +59,4 @@ stdenvNoCC.mkDerivation rec {
     changelog = "https://github.com/lambdaclass/ethrex/releases/tag/v${version}";
     maintainers = with maintainers; [ samoht9277 klaus993 ];
   };
-}
+})
