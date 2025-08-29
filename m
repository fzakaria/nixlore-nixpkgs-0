From: "mourogurt" <maxis1191@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qodeassist-plugin: add passthru test
Date: Fri, 29 Aug 2025 17:07:57 +0000
Message-ID: <438322.patch.8707b9b87df5@nixpkgs.nixlore.dev>
In-Reply-To: <438322@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322/commits/8707b9b87df55d59dc56a429ea10effb7a426efe
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qodeassist-plugin/default.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/qodeassist-plugin/default.nix b/pkgs/development/libraries/qodeassist-plugin/default.nix
index edd9bf28dae0..07cad76954ed 100644
--- a/pkgs/development/libraries/qodeassist-plugin/default.nix
+++ b/pkgs/development/libraries/qodeassist-plugin/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  runCommand,
   cmake,
   pkg-config,
   qttools,
@@ -50,6 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = "mkdir -p $out; cp -R lib $out/";
 
+  passthru.tests = {
+    test-version = runCommand "${finalAttrs.pname}-test" { } ''
+      QT_QPA_PLATFORM="offscreen" ${
+        lib.getExe (qtcreator.withPackages [ finalAttrs.finalPackage ])
+      } --version > $out
+      cat $out | grep 'qodeassist ${finalAttrs.version}'
+    '';
+  };
+
   meta = {
     description = "AI-powered coding assistant plugin for Qt Creator";
     longDescription = ''
