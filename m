From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode: add aarch64-linux support
Date: Thu, 23 Jul 2026 14:31:12 +0000
Message-ID: <544880.patch.f0ab3b8f15dc@nixpkgs.nixlore.dev>
In-Reply-To: <544880@nixpkgs.nixlore.dev>
References: <544880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544880/commits/f0ab3b8f15dc17d5d642d9bdfb71c4079722b0a1
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Derive HOST_ARCH from stdenv.hostPlatform instead of hardcoding i386, so
  the CMake native build targets the correct architecture on aarch64 and arm
- Add aarch64-linux to meta.platforms
- Pin python3Packages to python313Packages for a stable Python interpreter
- Switch robotframework override to overridePythonAttrs and pin version 6.1 to
  match the fetched source
---
 pkgs/by-name/re/renode/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index e2fbfd91c55b..4cb8dfde6d62 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -10,10 +10,19 @@
   gtk3-x11,
   gtk3,
   lib,
-  python3Packages,
+  python313Packages,
+  stdenv,
 }:
 
 let
+  hostArch =
+    if stdenv.hostPlatform.isx86 then
+      "i386"
+    else if stdenv.hostPlatform.isAarch64 then
+      "aarch64"
+    else
+      throw "renode: unsupported host architecture ${stdenv.hostPlatform.system}";
+
   resources = fetchFromGitHub {
     owner = "renode";
     repo = "renode-resources";
@@ -22,7 +31,7 @@ let
   };
 
   pythonLibs =
-    with python3Packages;
+    with python313Packages;
     makePythonPath [
       construct
       psutil
@@ -36,7 +45,8 @@ let
       # from tools/execution_tracer/requirements.txt
       pyelftools
 
-      (robotframework.overrideDerivation (oldAttrs: {
+      (robotframework.overridePythonAttrs (oldAttrs: {
+        version = "6.1";
         src = fetchFromGitHub {
           owner = "robotframework";
           repo = "robotframework";
@@ -151,7 +161,7 @@ buildDotnetModule rec {
           CMAKE_CONF_FLAGS+=" -DTARGET_WORDS_BIGENDIAN=1"
       fi
 
-      cmake $CMAKE_CONF_FLAGS -DHOST_ARCH=i386 $SOURCE
+      cmake $CMAKE_CONF_FLAGS -DHOST_ARCH=${hostArch} $SOURCE
       cmake --build . -j$NIX_BUILD_CORES
       popd
     done
@@ -194,6 +204,9 @@ buildDotnetModule rec {
       otavio
       znaniye
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 }
