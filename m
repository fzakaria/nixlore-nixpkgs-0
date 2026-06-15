From: =?utf-8?q?Ond=C5=99ej_Kvapil?= <git@viluon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] craftos-pc,craftos-pc-accelerated: add accelerated variant
Date: Mon, 15 Jun 2026 19:12:17 +0000
Message-ID: <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
In-Reply-To: <532060@nixpkgs.nixlore.dev>
References: <532060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532060/commits/5d055caf2551f8ffd4bb9dafd2af26d3af4a867f
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the LuaJIT-based accelerated variant.

Assisted-by: GitHub Copilot CLI, Claude Opus 4.8
---
 pkgs/by-name/cr/craftos-pc/package.nix        | 98 +++++++++++++------
 .../test-eval-hello-world/default.nix         |  3 +-
 .../test-eval-periphemu/default.nix           |  3 +-
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 72 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
index 5e94f15a5447..7fe844dec425 100644
--- a/pkgs/by-name/cr/craftos-pc/package.nix
+++ b/pkgs/by-name/cr/craftos-pc/package.nix
@@ -14,34 +14,64 @@
   pngpp,
   libwebp,
   libx11,
+  enableLuaJIT ? false,
 }:
 
 let
   version = "2.8.3";
-  craftos2-lua = fetchFromGitHub {
-    owner = "MCJack123";
-    repo = "craftos2-lua";
-    rev = "v${version}";
-    hash = "sha256-OCHN/ef83X4r5hZcPfFFvNJHjINCTiK+COf369/WPsA=";
-  };
   craftos2-rom = fetchFromGitHub {
     owner = "McJack123";
     repo = "craftos2-rom";
     rev = "v${version}";
     hash = "sha256-YidLt/JLwBMW0LMo5Q5PV6wGhF0J72FGX+iWYn6v0Z4=";
   };
+
+  luaCtx =
+    if enableLuaJIT then
+      {
+        pname = "craftos-pc-accelerated";
+        binName = "craftos-luajit";
+        luaDir = "craftos2-luajit";
+        luaLib = "libluajit-craftos.so";
+        luaSrc = fetchFromGitHub {
+          owner = "MCJack123";
+          repo = "craftos2-luajit";
+          rev = "4f4466fd3fafd3523e2c07e91c478b73b6748f0c";
+          hash = "sha256-YmecY6R2AHmk5S+RdfFtaXzLV9GksLdjTIGlrr+FpPo=";
+        };
+        craftosSrc = fetchFromGitHub {
+          owner = "MCJack123";
+          repo = "craftos2";
+          rev = "v${version}-luajit";
+          hash = "sha256-F7Y/9hlLL/r5R+oJtbIiQm8aZbKJqjl7AYrUum/+Aes=";
+        };
+      }
+    else
+      {
+        pname = "craftos-pc";
+        binName = "craftos";
+        luaDir = "craftos2-lua";
+        luaLib = "liblua${stdenv.hostPlatform.extensions.sharedLibrary}";
+        luaSrc = fetchFromGitHub {
+          owner = "MCJack123";
+          repo = "craftos2-lua";
+          rev = "v${version}";
+          hash = "sha256-OCHN/ef83X4r5hZcPfFFvNJHjINCTiK+COf369/WPsA=";
+        };
+        craftosSrc = fetchFromGitHub {
+          owner = "MCJack123";
+          repo = "craftos2";
+          rev = "v${version}";
+          hash = "sha256-DbxAsXxpsa42dF6DaLmgIa+Hs/PPqJ4dE97PoKxG2Ig=";
+        };
+      };
 in
 
-stdenv.mkDerivation rec {
-  pname = "craftos-pc";
+stdenv.mkDerivation (finalAttrs: {
+  pname = luaCtx.pname;
   inherit version;
 
-  src = fetchFromGitHub {
-    owner = "MCJack123";
-    repo = "craftos2";
-    rev = "v${version}";
-    hash = "sha256-DbxAsXxpsa42dF6DaLmgIa+Hs/PPqJ4dE97PoKxG2Ig=";
-  };
+  src = luaCtx.craftosSrc;
 
   nativeBuildInputs = [
     unzip
@@ -63,17 +93,15 @@ stdenv.mkDerivation rec {
     libx11
   ];
   strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
 
   preBuild = ''
-    cp -R ${craftos2-lua}/* ./craftos2-lua/
-    chmod -R u+w ./craftos2-lua
-    make -C craftos2-lua ${if stdenv.hostPlatform.isDarwin then "macosx" else "linux"}
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    make
-    runHook postBuild
+    cp -R ${luaCtx.luaSrc}/* ./${luaCtx.luaDir}/
+    chmod -R u+w ./${luaCtx.luaDir}
+    make -j"$NIX_BUILD_CORES" -C ${luaCtx.luaDir} ${
+      lib.optionalString (!enableLuaJIT) (if stdenv.hostPlatform.isDarwin then "macosx" else "linux")
+    }
   '';
 
   patches = [
@@ -87,13 +115,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin $out/lib $out/share/craftos $out/include
     DESTDIR=$out/bin make install
-    cp ./craftos2-lua/src/liblua${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
+    cp ./${luaCtx.luaDir}/src/${luaCtx.luaLib} $out/lib
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-      chmod +w $out/bin/craftos
-      install_name_tool -change liblua${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/liblua${stdenv.hostPlatform.extensions.sharedLibrary} $out/bin/craftos
+      chmod +w $out/bin/${luaCtx.binName}
+      install_name_tool -change ${luaCtx.luaLib} $out/lib/${luaCtx.luaLib} $out/bin/${luaCtx.binName}
     ''}
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
-      patchelf --replace-needed craftos2-lua/src/liblua${stdenv.hostPlatform.extensions.sharedLibrary} liblua${stdenv.hostPlatform.extensions.sharedLibrary} $out/bin/craftos
+      patchelf --replace-needed ${luaCtx.luaDir}/src/${luaCtx.luaLib} ${luaCtx.luaLib} $out/bin/${luaCtx.binName}
     ''}
     cp -R api $out/include/CraftOS-PC
     cp -R ${craftos2-rom}/* $out/share/craftos
@@ -113,12 +141,18 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests = {
-    eval-hello-world = callPackage ./test-eval-hello-world { };
-    eval-periphemu = callPackage ./test-eval-periphemu { };
+    eval-hello-world = callPackage ./test-eval-hello-world {
+      craftos-pc = finalAttrs.finalPackage;
+    };
+    eval-periphemu = callPackage ./test-eval-periphemu {
+      craftos-pc = finalAttrs.finalPackage;
+    };
   };
 
   meta = {
-    description = "Implementation of the CraftOS-PC API written in C++ using SDL";
+    description =
+      "Implementation of the CraftOS-PC API written in C++ using SDL"
+      + lib.optionalString enableLuaJIT " (LuaJIT-accelerated variant)";
     homepage = "https://www.craftos-pc.cc";
     license = with lib.licenses; [
       mit
@@ -130,6 +164,6 @@ stdenv.mkDerivation rec {
       tomodachi94
       viluon
     ];
-    mainProgram = "craftos";
+    mainProgram = luaCtx.binName;
   };
-}
+})
diff --git a/pkgs/by-name/cr/craftos-pc/test-eval-hello-world/default.nix b/pkgs/by-name/cr/craftos-pc/test-eval-hello-world/default.nix
index 2c4684724618..2deac524b5a8 100644
--- a/pkgs/by-name/cr/craftos-pc/test-eval-hello-world/default.nix
+++ b/pkgs/by-name/cr/craftos-pc/test-eval-hello-world/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   craftos-pc,
   gnugrep,
@@ -16,7 +17,7 @@ stdenv.mkDerivation {
     mkdir $HOME/.local $HOME/.config
     export XDG_CONFIG_DIR=$HOME/.config
     export XDG_DATA_DIR=$HOME/.local
-    craftos --headless --script ${./init.lua} | grep "Hello Nixpkgs!" > /dev/null
+    ${lib.getExe craftos-pc} --headless --script ${./init.lua} | grep "Hello Nixpkgs!" > /dev/null
     touch $out
   '';
 }
diff --git a/pkgs/by-name/cr/craftos-pc/test-eval-periphemu/default.nix b/pkgs/by-name/cr/craftos-pc/test-eval-periphemu/default.nix
index cdeba3e1c282..7a2ec47136ae 100644
--- a/pkgs/by-name/cr/craftos-pc/test-eval-periphemu/default.nix
+++ b/pkgs/by-name/cr/craftos-pc/test-eval-periphemu/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   craftos-pc,
   gnugrep,
@@ -15,7 +16,7 @@ stdenv.mkDerivation {
     mkdir $HOME/.local $HOME/.config
     export XDG_CONFIG_DIR=$HOME/.config
     export XDG_DATA_DIR=$HOME/.local
-    if craftos --headless --script ${./init.lua} | grep -q "FAIL"; then
+    if ${lib.getExe craftos-pc} --headless --script ${./init.lua} | grep -q "FAIL"; then
         exit 1
     fi
     touch $out
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 374dc64972dd..e78ed064e1a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1316,6 +1316,8 @@ with pkgs;
     else
       throw "freshBootstrapTools: unknown hostPlatform ${stdenv.hostPlatform.config}";
 
+  craftos-pc-accelerated = craftos-pc.override { enableLuaJIT = true; };
+
   inherit (callPackages ../tools/security/bitwarden-directory-connector { })
     bitwarden-directory-connector-cli
     bitwarden-directory-connector
