From: "Anton-4" <17049058+Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roc: nightly-2026-11-09-9e85de7 -> 0.1.0
Date: Wed, 02 Dec 2026 16:08:31 +0000
Message-ID: <596690.patch.55733585eca1@nixpkgs.nixlore.dev>
In-Reply-To: <596690@nixpkgs.nixlore.dev>
References: <596690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596690/commits/55733585eca137852873725d37954f6086446f03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 299cd99cc60aa6ec21e5c265ef7b0722bd903dd7)
---
 pkgs/by-name/ro/roc/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
index 7cdb8d2cf0dd..b04bca657cd9 100644
--- a/pkgs/by-name/ro/roc/package.nix
+++ b/pkgs/by-name/ro/roc/package.nix
@@ -10,18 +10,15 @@
   writableTmpDirAsHomeHook,
 }:
 
-let
-  nightlyTag = "nightly-2026-11-09-9e85de7";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "roc";
-  version = "0-unstable-2026-11-08";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "roc-lang";
     repo = "roc";
-    rev = "9e85de7aba79eaeb8ca589ab6a1ea581274c8930";
-    hash = "sha256-XK2CMrOkZ/03NC1X102RttEjFrtLT/1m9fZzy2eHuw8=";
+    tag = finalAttrs.version;
+    hash = "sha256-eYy8v4RcU7+yzFRZSS17on/hErx1Czv6hIZnUdPL3ZQ=";
   };
 
   # Includes prebuilt LLVM, LLD and Binaryen from roc-lang/roc-bootstrap.
@@ -39,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   zigBuildFlags = [
     "build-release"
-    "-Dcompiler-version=${nightlyTag}"
+    "-Dcompiler-version=${finalAttrs.version}"
     "-Dcoverage=false"
     "--system"
     "${finalAttrs.deps}"
@@ -118,7 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
         command = "roc version";
-        version = nightlyTag;
       };
 
       helloTest = testScript "roc-test-hello" ''
