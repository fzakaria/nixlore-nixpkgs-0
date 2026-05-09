From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iortcw: 1.51c -> 1.51c-unstable-2024-05-26
Date: Sat, 09 May 2026 14:15:02 +0000
Message-ID: <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
In-Reply-To: <518405@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405/commits/9f423a6bda4b390fb33a3b36cffc01a8d8d9d1f4
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iortcw/package.nix    | 13 ++++---
 pkgs/by-name/io/iortcw_sp/package.nix | 55 +++++++++++++++++++++------
 2 files changed, 51 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/io/iortcw/package.nix b/pkgs/by-name/io/iortcw/package.nix
index 1acfdff987e3..106fd530dfdc 100644
--- a/pkgs/by-name/io/iortcw/package.nix
+++ b/pkgs/by-name/io/iortcw/package.nix
@@ -6,7 +6,14 @@
 
 let
   mp = iortcw_sp.overrideAttrs (oldAttrs: {
+    pname = "iortcw-mp";
     sourceRoot = "${oldAttrs.src.name}/MP";
+    passthru = oldAttrs.passthru // {
+      executables = [
+        "iowolfded"
+        "iowolfmp"
+      ];
+    };
   });
 in
 buildEnv {
@@ -23,11 +30,7 @@ buildEnv {
   nativeBuildInputs = [ makeWrapper ];
 
   # so we can launch sp from mp game and vice versa
-  postBuild = ''
-    for i in `find -L $out/opt/iortcw -maxdepth 1 -type f -executable`; do
-      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
-    done
-  '';
+  postBuild = iortcw_sp.postInstall + mp.postInstall;
 
   meta = iortcw_sp.meta // {
     description = "Game engine for Return to Castle Wolfenstein";
diff --git a/pkgs/by-name/io/iortcw_sp/package.nix b/pkgs/by-name/io/iortcw_sp/package.nix
index 434850443189..2c11793a8796 100644
--- a/pkgs/by-name/io/iortcw_sp/package.nix
+++ b/pkgs/by-name/io/iortcw_sp/package.nix
@@ -4,23 +4,25 @@
   fetchFromGitHub,
   opusfile,
   libogg,
+  libvorbis,
   SDL2,
   openal,
   freetype,
   libjpeg,
   curl,
   makeWrapper,
+  bc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iortcw-sp";
-  version = "1.51c";
+  version = "1.51c-unstable-2024-05-26";
 
   src = fetchFromGitHub {
     owner = "iortcw";
     repo = "iortcw";
-    tag = finalAttrs.version;
-    hash = "sha256-3F8JAEuPydufXqeOGwYCX0M8pEVRyFZAu2TUFxZ+vDw=";
+    rev = "438e7d413b5f7277187c35b032eb0ef9093ae778";
+    hash = "sha256-ME8b6drkZek0GJ3YPT5E5YW+aTHGAKLRPsE7hM3f8bE=";
   };
 
   strictDeps = true;
@@ -31,6 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace code/tools/lcc/src/{c.h,init.c,simp.c,stmt.c} \
       --replace-fail 'constexpr' 'const_expr'
+    substituteInPlace Makefile \
+      --replace-fail "gcc" "cc"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Makefile \
+       --replace-fail "-framework SDL2" "-lSDL2"
   '';
 
   enableParallelBuilding = true;
@@ -49,13 +57,17 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     opusfile
     libogg
+    libvorbis
     SDL2
     freetype
     libjpeg
     openal
     curl
   ];
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    bc
+  ];
 
   env = {
     NIX_CFLAGS_COMPILE = toString [
@@ -67,17 +79,36 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
-  postInstall = ''
-    for i in `find $out/opt/iortcw -maxdepth 1 -type f -executable`; do
-      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
-    done
-  '';
+  postInstall =
+    let
+      arch =
+        if stdenv.hostPlatform.isx86_64 then
+          "x86_64"
+        else if stdenv.hostPlatform.isAarch64 then
+          if stdenv.hostPlatform.isDarwin then "arm64" else "aarch64"
+        else
+          throw "Unsupported architecture";
+    in
+    ''
+      cd "$out/opt/iortcw"
+      mkdir -p "$out/bin"
+
+      for name in ${lib.escapeShellArgs finalAttrs.passthru.executables}; do
+        makeWrapper "$out/opt/iortcw/$name.${arch}" "$out/bin/$name" \
+          --chdir "$out/opt/iortcw"
+      done
+    '';
+
+  passthru.executables = [ "iowolfsp" ];
 
   meta = {
     description = "Single player version of game engine for Return to Castle Wolfenstein";
-    homepage = finalAttrs.src.meta.homepage;
+    homepage = "https://github.com/iortcw/iortcw";
     license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ rjpcasalino ];
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [
+      r4v3n6101
+      rjpcasalino
+    ];
   };
 })
