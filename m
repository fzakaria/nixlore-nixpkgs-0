From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cryptop: fetch from GitHub upstream
Date: Wed, 20 May 2026 20:04:21 +0000
Message-ID: <522357.patch.1037fd449447@nixpkgs.nixlore.dev>
In-Reply-To: <522357@nixpkgs.nixlore.dev>
References: <522357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522357/commits/1037fd44944776b979fb51d91af55734af185071
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptop/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/cryptop/package.nix b/pkgs/by-name/cr/cryptop/package.nix
index 9f7c4ea83e3f..d752b34e6495 100644
--- a/pkgs/by-name/cr/cryptop/package.nix
+++ b/pkgs/by-name/cr/cryptop/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   python3Packages,
-  fetchPypi,
+  fetchFromGitHub,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cryptop";
@@ -9,9 +9,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    sha256 = "0akrrz735vjfrm78plwyg84vabj0x3qficq9xxmy9kr40fhdkzpb";
+  src = fetchFromGitHub {
+    owner = "huwwp";
+    repo = "cryptop";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-lrHTtTQJ9Zuspt+LRT9WjmCruhwms6FUM3EFo6PZ26A=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -22,7 +24,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     requests-cache
   ];
 
-  # No tests in archive
+  # No tests
   doCheck = false;
 
   meta = {
