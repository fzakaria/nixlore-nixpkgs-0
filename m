From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iortcw_sp: migrate to by-name
Date: Sat, 22 Aug 2026 13:41:17 +0000
Message-ID: <555400.patch.13e7ac9c3909@nixpkgs.nixlore.dev>
In-Reply-To: <555400@nixpkgs.nixlore.dev>
References: <555400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555400/commits/13e7ac9c390982faa4fd7ca29b5045e2d298022b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iortcw/package.nix    | 11 ++--
 pkgs/by-name/io/iortcw/sp.nix         | 83 ---------------------------
 pkgs/by-name/io/iortcw_sp/package.nix | 83 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  3 -
 4 files changed, 88 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/by-name/io/iortcw/sp.nix
 create mode 100644 pkgs/by-name/io/iortcw_sp/package.nix

diff --git a/pkgs/by-name/io/iortcw/package.nix b/pkgs/by-name/io/iortcw/package.nix
index 4fdcec1e5e93..1acfdff987e3 100644
--- a/pkgs/by-name/io/iortcw/package.nix
+++ b/pkgs/by-name/io/iortcw/package.nix
@@ -1,21 +1,20 @@
 {
   buildEnv,
-  callPackage,
   makeWrapper,
+  iortcw_sp,
 }:
 
 let
-  sp = callPackage ./sp.nix { };
-  mp = sp.overrideAttrs (oldAttrs: {
+  mp = iortcw_sp.overrideAttrs (oldAttrs: {
     sourceRoot = "${oldAttrs.src.name}/MP";
   });
 in
 buildEnv {
-  inherit (sp) version;
+  inherit (iortcw_sp) version;
   pname = "iortcw";
 
   paths = [
-    sp
+    iortcw_sp
     mp
   ];
 
@@ -30,7 +29,7 @@ buildEnv {
     done
   '';
 
-  meta = sp.meta // {
+  meta = iortcw_sp.meta // {
     description = "Game engine for Return to Castle Wolfenstein";
   };
 }
diff --git a/pkgs/by-name/io/iortcw/sp.nix b/pkgs/by-name/io/iortcw/sp.nix
deleted file mode 100644
index 434850443189..000000000000
--- a/pkgs/by-name/io/iortcw/sp.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  opusfile,
-  libogg,
-  SDL2,
-  openal,
-  freetype,
-  libjpeg,
-  curl,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "iortcw-sp";
-  version = "1.51c";
-
-  src = fetchFromGitHub {
-    owner = "iortcw";
-    repo = "iortcw";
-    tag = finalAttrs.version;
-    hash = "sha256-3F8JAEuPydufXqeOGwYCX0M8pEVRyFZAu2TUFxZ+vDw=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  # Constexpr is a reserved keyword since C++11 that can't be overwritten. Replacing constexpr with
-  # const_expr is necessary in this case for the build to function.
-  postPatch = ''
-    substituteInPlace code/tools/lcc/src/{c.h,init.c,simp.c,stmt.c} \
-      --replace-fail 'constexpr' 'const_expr'
-  '';
-
-  enableParallelBuilding = true;
-
-  sourceRoot = "${finalAttrs.src.name}/SP";
-
-  makeFlags = [
-    "USE_INTERNAL_LIBS=0"
-    "COPYDIR=${placeholder "out"}/opt/iortcw"
-    "USE_OPENAL_DLOPEN=0"
-    "USE_CURL_DLOPEN=0"
-  ];
-
-  installTargets = [ "copyfiles" ];
-
-  buildInputs = [
-    opusfile
-    libogg
-    SDL2
-    freetype
-    libjpeg
-    openal
-    curl
-  ];
-  nativeBuildInputs = [ makeWrapper ];
-
-  env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-I${lib.getInclude SDL2}/include/SDL2"
-      "-I${opusfile.dev}/include/opus"
-    ];
-    NIX_CFLAGS_LINK = toString [
-      "-lSDL2"
-    ];
-  };
-
-  postInstall = ''
-    for i in `find $out/opt/iortcw -maxdepth 1 -type f -executable`; do
-      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
-    done
-  '';
-
-  meta = {
-    description = "Single player version of game engine for Return to Castle Wolfenstein";
-    homepage = finalAttrs.src.meta.homepage;
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ rjpcasalino ];
-  };
-})
diff --git a/pkgs/by-name/io/iortcw_sp/package.nix b/pkgs/by-name/io/iortcw_sp/package.nix
new file mode 100644
index 000000000000..434850443189
--- /dev/null
+++ b/pkgs/by-name/io/iortcw_sp/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  opusfile,
+  libogg,
+  SDL2,
+  openal,
+  freetype,
+  libjpeg,
+  curl,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iortcw-sp";
+  version = "1.51c";
+
+  src = fetchFromGitHub {
+    owner = "iortcw";
+    repo = "iortcw";
+    tag = finalAttrs.version;
+    hash = "sha256-3F8JAEuPydufXqeOGwYCX0M8pEVRyFZAu2TUFxZ+vDw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Constexpr is a reserved keyword since C++11 that can't be overwritten. Replacing constexpr with
+  # const_expr is necessary in this case for the build to function.
+  postPatch = ''
+    substituteInPlace code/tools/lcc/src/{c.h,init.c,simp.c,stmt.c} \
+      --replace-fail 'constexpr' 'const_expr'
+  '';
+
+  enableParallelBuilding = true;
+
+  sourceRoot = "${finalAttrs.src.name}/SP";
+
+  makeFlags = [
+    "USE_INTERNAL_LIBS=0"
+    "COPYDIR=${placeholder "out"}/opt/iortcw"
+    "USE_OPENAL_DLOPEN=0"
+    "USE_CURL_DLOPEN=0"
+  ];
+
+  installTargets = [ "copyfiles" ];
+
+  buildInputs = [
+    opusfile
+    libogg
+    SDL2
+    freetype
+    libjpeg
+    openal
+    curl
+  ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-I${lib.getInclude SDL2}/include/SDL2"
+      "-I${opusfile.dev}/include/opus"
+    ];
+    NIX_CFLAGS_LINK = toString [
+      "-lSDL2"
+    ];
+  };
+
+  postInstall = ''
+    for i in `find $out/opt/iortcw -maxdepth 1 -type f -executable`; do
+      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
+    done
+  '';
+
+  meta = {
+    description = "Single player version of game engine for Return to Castle Wolfenstein";
+    homepage = finalAttrs.src.meta.homepage;
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ rjpcasalino ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96c12dfee589..33fd8fc97c41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9824,9 +9824,6 @@ with pkgs;
 
   freeciv_gtk = freeciv;
 
-  # used as base package for iortcw forks
-  iortcw_sp = callPackage ../by-name/io/iortcw/sp.nix { };
-
   katagoWithCuda = katago.override {
     backend = "cuda";
   };
