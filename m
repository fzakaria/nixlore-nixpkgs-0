From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badkeys: 0.0.20 -> 0.0.22
Date: Mon, 09 Nov 2026 06:36:52 +0000
Message-ID: <585283.patch.c0a9bed377c0@nixpkgs.nixlore.dev>
In-Reply-To: <585283@nixpkgs.nixlore.dev>
References: <585283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585283/commits/c0a9bed377c07182790ef69213e52b5590620b83
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `versionCheckHook`
Added needed python dependency `pyopenssl`
---
 pkgs/by-name/ba/badkeys/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
index 64083676bc6d..3207f253c54d 100644
--- a/pkgs/by-name/ba/badkeys/package.nix
+++ b/pkgs/by-name/ba/badkeys/package.nix
@@ -4,18 +4,19 @@
   fetchFromGitHub,
   python3Packages,
   testers,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "badkeys";
-  version = "0.0.20";
+  version = "0.0.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "badkeys";
     repo = "badkeys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cefoHPajW9sZXsGCehk4pW4J32AASCxYnaAVOi9q4Yw=";
+    hash = "sha256-ylGPxumqROB1GyXhZYi4ow6qqcsvaZFMWb9+c4JaCNs=";
   };
 
   build-system = with python3Packages; [
@@ -28,6 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     [
       cryptography
       gmpy2
+      pyopenssl
     ]
     ++ lib.concatAttrValues (finalAttrs.passthru.optional-dependencies);
 
@@ -44,6 +46,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tests.version = testers.testVersion { package = badkeys; };
   };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Tool to find common vulnerabilities in cryptographic public keys";
     homepage = "https://badkeys.info/";
