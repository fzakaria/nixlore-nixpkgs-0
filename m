From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] afew: use versionCheckHook
Date: Wed, 22 Jul 2026 11:55:36 +0000
Message-ID: <544521.patch.cb61121b52d7@nixpkgs.nixlore.dev>
In-Reply-To: <544521@nixpkgs.nixlore.dev>
References: <544521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544521/commits/cb61121b52d7bfbfeafa516498404f959bb712e4
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suugested in https://github.com/NixOS/nixpkgs/pull/544256#issuecomment-5036216052.
---
 pkgs/by-name/af/afew/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
index 88fe95b65f27..b05832844862 100644
--- a/pkgs/by-name/af/afew/package.nix
+++ b/pkgs/by-name/af/afew/package.nix
@@ -3,8 +3,7 @@
   python3Packages,
   fetchPypi,
   pkgs,
-  testers,
-  afew,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -39,6 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = [
     pkgs.notmuch
+    versionCheckHook
   ]
   ++ (with python3Packages; [
     freezegun
@@ -55,12 +55,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "man"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = afew;
-    };
-  };
-
   meta = {
     homepage = "https://github.com/afewmail/afew";
     description = "Initial tagging script for notmuch mail";
