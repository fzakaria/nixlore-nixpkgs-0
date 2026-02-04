From: "trivaris" <git@trivaris.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] millennium: remove milennium-python and replace with nixpkgs' python, update sources.json to use specific commit hashes instead of branches, remove redundant fallbacks in package inputs, clean up buildscript of milennium-64 and -32
Date: Wed, 04 Feb 2026 21:13:26 +0000
Message-ID: <487045.patch.83d394344272@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045/commits/83d39434427250300031bd6d3ffa9d2d1dda9e81
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millennium/assets.nix        |  7 ++-
 pkgs/by-name/mi/millennium/frontend.nix      |  7 ++-
 pkgs/by-name/mi/millennium/millennium-32.nix | 20 +++----
 pkgs/by-name/mi/millennium/millennium-64.nix | 56 +++++---------------
 pkgs/by-name/mi/millennium/package.nix       | 26 ++++-----
 pkgs/by-name/mi/millennium/python.nix        | 32 -----------
 pkgs/by-name/mi/millennium/shims.nix         |  7 ++-
 pkgs/by-name/mi/millennium/sources.json      |  8 +--
 8 files changed, 43 insertions(+), 120 deletions(-)
 delete mode 100644 pkgs/by-name/mi/millennium/python.nix

diff --git a/pkgs/by-name/mi/millennium/assets.nix b/pkgs/by-name/mi/millennium/assets.nix
index 508c665c432b..6bb0a8e5e9ff 100644
--- a/pkgs/by-name/mi/millennium/assets.nix
+++ b/pkgs/by-name/mi/millennium/assets.nix
@@ -1,9 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
 
-  millennium-src ? (fetchFromGitHub (lib.importJSON ./sources.json).millennium-src),
+  millennium-src,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium-assets";
@@ -25,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     description = "Python Assets for Millennium";
 
-    maintainers = with lib.maintainers; [
-      trivaris
+    maintainers = [
+      lib.maintainers.trivaris
     ];
 
     platforms = [
diff --git a/pkgs/by-name/mi/millennium/frontend.nix b/pkgs/by-name/mi/millennium/frontend.nix
index a2e14b788a4b..367a17b8559c 100644
--- a/pkgs/by-name/mi/millennium/frontend.nix
+++ b/pkgs/by-name/mi/millennium/frontend.nix
@@ -6,9 +6,8 @@
 
   lib,
   stdenv,
-  fetchFromGitHub,
 
-  millennium-src ? (fetchFromGitHub (lib.importJSON ./sources.json).millennium-src),
+  millennium-src,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium-frontend";
@@ -54,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     description = "Frontend for Millennium";
 
-    maintainers = with lib.maintainers; [
-      trivaris
+    maintainers = [
+      lib.maintainers.trivaris
     ];
 
     platforms = [
diff --git a/pkgs/by-name/mi/millennium/millennium-32.nix b/pkgs/by-name/mi/millennium/millennium-32.nix
index d8a663e0d82f..f9cd5552d484 100644
--- a/pkgs/by-name/mi/millennium/millennium-32.nix
+++ b/pkgs/by-name/mi/millennium/millennium-32.nix
@@ -7,15 +7,11 @@
   pkgsi686Linux,
 
   lib,
-  callPackage,
-  fetchFromGitHub,
 
-  sourcesJson ? ./sources.json,
-  inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
-
-  millennium-shims ? callPackage ./shims.nix { inherit (inputs) millennium-src; },
-  millennium-frontend ? callPackage ./frontend.nix { inherit (inputs) millennium-src; },
-  millennium-python ? callPackage ./python.nix { },
+  inputs,
+  millennium-python ? pkgsi686Linux.python311,
+  millennium-shims,
+  millennium-frontend,
 }:
 pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "millennium-32";
@@ -35,8 +31,8 @@ pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
     pkgsi686Linux.libpsl
     pkgsi686Linux.openssl
     pkgsi686Linux.libxtst
-    cacert
     millennium-python
+    cacert
   ];
 
   cmakeGenerator = "Ninja";
@@ -49,9 +45,9 @@ pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
     "-DNIX_FRONTEND=${millennium-frontend}/share/frontend"
     "-DNIX_SHIMS=${millennium-shims}/share/millennium/shims"
     "-DNIX_PYTHON=${millennium-python}"
+    "-DNIX_PYTHON_LIB=${millennium-python}/lib/libpython${millennium-python.pythonVersion}.so"
     "-DCURL_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"
     "-DCURL_CA_PATH=${cacert}/etc/ssl/certs"
-    "--preset=linux-release"
   ];
 
   postPatch = ''
@@ -131,8 +127,8 @@ pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     description = "32-bit Millennium Library for interfacing with the 32-bit Steam frontend";
 
-    maintainers = with lib.maintainers; [
-      trivaris
+    maintainers = [
+      lib.maintainers.trivaris
     ];
 
     platforms = [
diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix
index ab1c92618141..ac35e33f238f 100644
--- a/pkgs/by-name/mi/millennium/millennium-64.nix
+++ b/pkgs/by-name/mi/millennium/millennium-64.nix
@@ -7,15 +7,8 @@
 
   lib,
   stdenv,
-  callPackage,
-  fetchFromGitHub,
 
-  sourcesJson ? ./sources.json,
-  inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
-
-  millennium-shims,
-  millennium-frontend,
-  millennium-python,
+  inputs,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium-64";
@@ -42,17 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DGITHUB_ACTION_BUILD=ON"
     "-DDISTRO_NIX=ON"
     "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
-    "-DFETCHCONTENT_SOURCE_DIR_ABSEIL=${placeholder "out"}/../deps/abseil"
-    "-DFETCHCONTENT_SOURCE_DIR_RE2=${placeholder "out"}/../deps/re2"
   ];
 
-  preConfigure = ''
-    cmakeFlagsArray+=(
-      "-DFETCHCONTENT_SOURCE_DIR_ABSEIL=$(pwd)/deps/abseil"
-      "-DFETCHCONTENT_SOURCE_DIR_RE2=$(pwd)/deps/re2"
-    )
-  '';
-
   postPatch = ''
     mkdir -p deps
 
@@ -64,39 +48,25 @@ stdenv.mkDerivation (finalAttrs: {
       chmod -R u+w "deps/$name"
     }
 
-    echo "[Nix Millennium Build Setup] Copying all inputs..."
-    ${
-      let
-        deps = [
-          "zlib"
-          "luajit"
-          "luajson"
-          "minhook"
-          "mini"
-          "websocketpp"
-          "fmt"
-          "json"
-          "libgit2"
-          "minizip"
-          "curl"
-          "incbin"
-          "asio"
-          "abseil"
-          "re2"
-        ];
-      in
-      lib.concatStrings (map (dep: "prepare_dep ${dep} \"${inputs."${dep}-src"}\"\n") deps)
-    }
+    echo "[Nix Millennium Build Setup] Copying flake inputs to local writable directories"
+    prepare_dep abseil "${inputs.abseil-src}"
+    prepare_dep re2 "${inputs.re2-src}"
+
+    echo "[Nix Millennium Build Setup] Initializing Git Repos and adding Dummy Commits"
+    echo "[Nix Millennium Build Setup] Dummy commits are used to determine versions, but flake inputs strip git history, causing issues"
 
-    echo "[Nix Millennium Build Setup] Initializing Git..."
     export HOME=$(pwd)
+
     git config --global init.defaultBranch main
     git config --global user.email "nix-build@localhost"
     git config --global user.name "Nix Build"
+
     git init
     git add .
     git commit -m "Dummy commit for build" > /dev/null 2>&1
 
+    chmod -R u+rwx deps/
+
     echo "[Nix] Patching CMakeLists to IGNORE 32-bit source..."
     sed -i '/add_subdirectory.*src)/s/^/#/' CMakeLists.txt
   '';
@@ -121,8 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     description = "Main Millennium Library used to load and apply plugins and themes";
 
-    maintainers = with lib.maintainers; [
-      trivaris
+    maintainers = [
+      lib.maintainers.trivaris
     ];
 
     platforms = [
diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index c4e0efd87ff7..b4ac95e83f72 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -3,28 +3,20 @@
   stdenv,
   callPackage,
   fetchFromGitHub,
+  pkgsi686Linux,
 
   sourcesJson ? ./sources.json,
   inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
 
+  millennium-python ? pkgsi686Linux.python311,
   millennium-shims ? callPackage ./shims.nix { inherit (inputs) millennium-src; },
   millennium-assets ? callPackage ./assets.nix { inherit (inputs) millennium-src; },
   millennium-frontend ? callPackage ./frontend.nix { inherit (inputs) millennium-src; },
-  millennium-python ? callPackage ./python.nix { },
 
-  millennium32 ? (
-    callPackage ./millennium-32.nix {
-      inherit
-        inputs
-        millennium-shims
-        millennium-frontend
-        millennium-python
-        ;
-    }
-  ),
+  millennium-64 ? (callPackage ./millennium-64.nix { inherit inputs; }),
 
-  millennium64 ? (
-    callPackage ./millennium-64.nix {
+  millennium-32 ? (
+    callPackage ./millennium-32.nix {
       inherit
         inputs
         millennium-shims
@@ -47,10 +39,10 @@ stdenv.mkDerivation {
     mkdir -p $out/lib
 
     echo "Merging 32-bit libraries..."
-    cp -v ${millennium32}/lib/*.so $out/lib/
+    cp -v ${millennium-32}/lib/*.so $out/lib/
 
     echo "Merging 64-bit libraries..."
-    cp -v ${millennium64}/lib/*.so $out/lib/
+    cp -v ${millennium-64}/lib/*.so $out/lib/
   '';
 
   passthru = {
@@ -67,8 +59,8 @@ stdenv.mkDerivation {
 
     longDescription = "An open-source low-code modding framework to create, manage and use themes/plugins for the desktop Steam Client without any low-level internal interaction or overhead";
 
-    maintainers = with lib.maintainers; [
-      trivaris
+    maintainers = [
+      lib.maintainers.trivaris
     ];
 
     platforms = [
diff --git a/pkgs/by-name/mi/millennium/python.nix b/pkgs/by-name/mi/millennium/python.nix
deleted file mode 100644
index a8de4e78b6b5..000000000000
--- a/pkgs/by-name/mi/millennium/python.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  symlinkJoin,
-  pkgsi686Linux,
-}:
-let
-  python = pkgsi686Linux.python311;
-in
-symlinkJoin {
-  pname = "millennium-python";
-  inherit (python) version;
-  paths = [ python ];
-
-  postBuild = ''
-    mkdir -p $out/lib
-    ln -s ${python}/lib/libpython3.11.so.1.0 $out/lib/libpython-3.11.8.so
-  '';
-
-  meta = {
-    homepage = "https://steambrew.app/";
-    license = lib.licenses.mit;
-    description = "Python 3.11 environment for Millennium";
-
-    maintainers = with lib.maintainers; [
-      trivaris
-    ];
-
-    platforms = [
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/by-name/mi/millennium/shims.nix b/pkgs/by-name/mi/millennium/shims.nix
index cf243841341d..b3a3290b830d 100644
--- a/pkgs/by-name/mi/millennium/shims.nix
+++ b/pkgs/by-name/mi/millennium/shims.nix
@@ -6,9 +6,8 @@
 
   lib,
   stdenv,
-  fetchFromGitHub,
 
-  millennium-src ? (fetchFromGitHub (lib.importJSON ./sources.json).millennium-src),
+  millennium-src,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium-shims";
@@ -54,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     description = "Millennium Shims to inject into Steam";
 
-    maintainers = with lib.maintainers; [
-      trivaris
+    maintainers = [
+      lib.maintainers.trivaris
     ];
 
     platforms = [
diff --git a/pkgs/by-name/mi/millennium/sources.json b/pkgs/by-name/mi/millennium/sources.json
index 76dca7e0f00b..cb02434f9996 100644
--- a/pkgs/by-name/mi/millennium/sources.json
+++ b/pkgs/by-name/mi/millennium/sources.json
@@ -2,8 +2,8 @@
     "millennium-src" : {
         "owner": "SteamClientHomebrew",
         "repo": "Millennium",
-        "rev": "4722a8ec5824e0425a3d07f2c21935dbf694813f",
-        "hash" : "sha256-vtnqP4WxEr8C0vJ59rvEPSJTAyx0MmxzIEn+HrlCobI="
+        "rev": "1bc62c94a06f25f7e8d7e269f11cd968cf576bff",
+        "hash" : "sha256-MceGTpXobCAh5Ll/1iTWcEf6/nHY3Ll1t06JxbYc+Co="
     },
     "zlib-src" : {
         "owner": "zlib-ng",
@@ -20,7 +20,7 @@
     "luajson-src" : {
         "owner": "SteamClientHomebrew",
         "repo": "LuaJSON",
-        "rev": "master",
+        "rev": "0c1fabf07c42f3907287d1e4f729e0620c1fe6fd",
         "hash" : "sha256-5Mdp4jp+rqz2ufkBa1gMfd8nep+Um+mBdr6+Ut6yz9I="
     },
     "minhook-src" : {
@@ -74,7 +74,7 @@
     "incbin-src" : {
         "owner": "graphitemaster",
         "repo": "incbin",
-        "rev": "main",
+        "rev": "22061f51fe9f2f35f061f85c2b217b55dd75310d",
         "hash" : "sha256-vgOfViZnWTKpBB6vDNDJSB3YuuGGVhg++zsi9Ubatno="
     },
     "asio-src" : {
