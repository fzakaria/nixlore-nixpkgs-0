From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten: 6.0.2 -> 6.0.5
Date: Thu, 30 Jul 2026 00:15:18 +0000
Message-ID: <547254.patch.0599776be243@nixpkgs.nixlore.dev>
In-Reply-To: <547254@nixpkgs.nixlore.dev>
References: <547254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547254/commits/0599776be2430e403167c515e224da5c9f043832
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emscripten-core/emscripten/blob/6.0.5/ChangeLog.md

Upstream moved EXPECTED_LLVM_VERSION from 23 to 24 in this range, so the
hardcoded sed matched nothing and left the check set to 24 while this
package supplies LLVM 22. Replace the sed with substituteInPlace
--replace-fail and take the value from llvmPackages, so a future upstream
change to this constant stops the build instead of passing silently.
---
 .../development/compilers/emscripten/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 3d4d7c0db0c1..28cc69a4cb4d 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -22,7 +22,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "emscripten";
-  version = "6.0.2";
+  version = "6.0.5";
 
   llvmEnv = symlinkJoin {
     name = "emscripten-llvm-${version}";
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     name = "emscripten-node-modules-${version}";
     inherit pname version src;
 
-    npmDepsHash = "sha256-uZSDPdMNT50JBg4e16cHDoon0cunxB/JyWWkj67X5ls=";
+    npmDepsHash = "sha256-iVK19noxfVIduglYPyqWcTN1DABgZKzhU63BuGj5kMM=";
 
     dontBuild = true;
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "emscripten-core";
     repo = "emscripten";
-    hash = "sha256-tFJ699cOOmv1uEsl5RzsIV5gosOgTvMX2UQYTb0x7Gk=";
+    hash = "sha256-OhLNKqlWGseAN6Qqes5Iu6B7pQ9w9bJmLhMBFb/Rr68=";
     rev = version;
   };
 
@@ -79,8 +79,14 @@ stdenv.mkDerivation rec {
 
         patchShebangs .
 
-        # emscripten 5.0.0 expects LLVM tip-of-tree instead of LLVM 22
-        sed -i -e "s/EXPECTED_LLVM_VERSION = 23/EXPECTED_LLVM_VERSION = 22/g" tools/shared.py
+        # Emscripten requires an unreleased LLVM version. Set the check to the
+        # LLVM version that this package supplies. The --replace-fail flag stops
+        # the build if Emscripten changes this constant. A sed command for a
+        # fixed version does not give an error. It leaves the check at an LLVM
+        # version that this package does not have.
+        substituteInPlace tools/shared.py \
+          --replace-fail "EXPECTED_LLVM_VERSION = 24" \
+            "EXPECTED_LLVM_VERSION = ${lib.versions.major llvmPackages.llvm.version}"
 
         # fixes cmake support
         sed -i -e "s/print \('emcc (Emscript.*\)/sys.stderr.write(\1); sys.stderr.flush()/g" emcc.py
