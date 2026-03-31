From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objfw: 1.3.2 -> 1.5.1
Date: Tue, 31 Mar 2026 20:17:03 +0000
Message-ID: <505445.patch.0ce286db5897@nixpkgs.nixlore.dev>
In-Reply-To: <505445@nixpkgs.nixlore.dev>
References: <505445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505445/commits/0ce286db5897c814adbebb8aed1ced38c4af6dae
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index 0ddcc1fc0795..6c46a4828b0b 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -3,7 +3,8 @@
   autogen,
   automake,
   clangStdenv,
-  fetchfossil,
+  fetchFromGitea,
+  gitUpdater,
   lib,
   objfw,
   writeTextDir,
@@ -11,12 +12,14 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "objfw";
-  version = "1.3.2";
+  version = "1.5.1";
 
-  src = fetchfossil {
-    url = "https://objfw.nil.im/home";
+  src = fetchFromGitea {
+    domain = "git.nil.im";
+    owner = "ObjFW";
+    repo = "ObjFW";
     rev = "${finalAttrs.version}-release";
-    hash = "sha256-cFYsiNG60FyDXAeiuBZn/u/1dEawVAxF7EDFBZRYt7w=";
+    hash = "sha256-5ECvNsDU3MagbS2tVq2sJCRMQHBkCuMQHqpWlB6tbR8=";
   };
 
   nativeBuildInputs = [
@@ -36,6 +39,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     build-hello-world = (import ./test-build-and-run.nix) { inherit clangStdenv objfw writeTextDir; };
   };
 
+  passthru.updateScript = gitUpdater { rev-suffix = "-release"; };
+
   meta = {
     description = "Portable framework for the Objective-C language";
     homepage = "https://objfw.nil.im";
