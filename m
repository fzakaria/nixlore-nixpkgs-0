From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] iortcw: move to by-name/
Date: Fri, 24 Oct 2025 23:58:08 +0000
Message-ID: <455402.patch.40fe2a0d6647@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/40fe2a0d664704d0887333f7f37169d15a97ef6c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iortcw/package.nix | 35 +++++++++++++++
 pkgs/by-name/io/iortcw/sp.nix      | 69 ++++++++++++++++++++++++++++++
 pkgs/games/iortcw/default.nix      | 35 ---------------
 pkgs/games/iortcw/sp.nix           | 69 ------------------------------
 pkgs/top-level/all-packages.nix    |  3 +-
 5 files changed, 105 insertions(+), 106 deletions(-)
 create mode 100644 pkgs/by-name/io/iortcw/package.nix
 create mode 100644 pkgs/by-name/io/iortcw/sp.nix
 delete mode 100644 pkgs/games/iortcw/default.nix
 delete mode 100644 pkgs/games/iortcw/sp.nix

diff --git a/pkgs/by-name/io/iortcw/package.nix b/pkgs/by-name/io/iortcw/package.nix
new file mode 100644
index 000000000000..49ceab43c5aa
--- /dev/null
+++ b/pkgs/by-name/io/iortcw/package.nix
@@ -0,0 +1,35 @@
+{
+  buildEnv,
+  callPackage,
+  makeWrapper,
+}:
+
+let
+  sp = callPackage ./sp.nix { };
+  mp = sp.overrideAttrs (oldAttrs: {
+    sourceRoot = "${oldAttrs.src.name}/MP";
+  });
+in
+buildEnv {
+  name = "iortcw";
+
+  paths = [
+    sp
+    mp
+  ];
+
+  pathsToLink = [ "/opt" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # so we can launch sp from mp game and vice versa
+  postBuild = ''
+    for i in `find -L $out/opt/iortcw -maxdepth 1 -type f -executable`; do
+      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
+    done
+  '';
+
+  meta = sp.meta // {
+    description = "Game engine for Return to Castle Wolfenstein";
+  };
+}
diff --git a/pkgs/by-name/io/iortcw/sp.nix b/pkgs/by-name/io/iortcw/sp.nix
new file mode 100644
index 000000000000..b614d3b37f0f
--- /dev/null
+++ b/pkgs/by-name/io/iortcw/sp.nix
@@ -0,0 +1,69 @@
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
+stdenv.mkDerivation rec {
+  pname = "iortcw-sp";
+  version = "1.51c";
+
+  src = fetchFromGitHub {
+    owner = "iortcw";
+    repo = "iortcw";
+    rev = version;
+    sha256 = "0g5wgqb1gm34pd05dj2i8nj3qhsz0831p3m7bsgxpjcg9c00jpyw";
+  };
+
+  enableParallelBuilding = true;
+
+  sourceRoot = "${src.name}/SP";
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
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-I${lib.getInclude SDL2}/include/SDL2"
+    "-I${opusfile.dev}/include/opus"
+  ];
+  NIX_CFLAGS_LINK = [ "-lSDL2" ];
+
+  postInstall = ''
+    for i in `find $out/opt/iortcw -maxdepth 1 -type f -executable`; do
+      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
+    done
+  '';
+
+  meta = with lib; {
+    description = "Single player version of game engine for Return to Castle Wolfenstein";
+    homepage = src.meta.homepage;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ rjpcasalino ];
+  };
+}
diff --git a/pkgs/games/iortcw/default.nix b/pkgs/games/iortcw/default.nix
deleted file mode 100644
index 49ceab43c5aa..000000000000
--- a/pkgs/games/iortcw/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  buildEnv,
-  callPackage,
-  makeWrapper,
-}:
-
-let
-  sp = callPackage ./sp.nix { };
-  mp = sp.overrideAttrs (oldAttrs: {
-    sourceRoot = "${oldAttrs.src.name}/MP";
-  });
-in
-buildEnv {
-  name = "iortcw";
-
-  paths = [
-    sp
-    mp
-  ];
-
-  pathsToLink = [ "/opt" ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  # so we can launch sp from mp game and vice versa
-  postBuild = ''
-    for i in `find -L $out/opt/iortcw -maxdepth 1 -type f -executable`; do
-      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
-    done
-  '';
-
-  meta = sp.meta // {
-    description = "Game engine for Return to Castle Wolfenstein";
-  };
-}
diff --git a/pkgs/games/iortcw/sp.nix b/pkgs/games/iortcw/sp.nix
deleted file mode 100644
index b614d3b37f0f..000000000000
--- a/pkgs/games/iortcw/sp.nix
+++ /dev/null
@@ -1,69 +0,0 @@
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
-stdenv.mkDerivation rec {
-  pname = "iortcw-sp";
-  version = "1.51c";
-
-  src = fetchFromGitHub {
-    owner = "iortcw";
-    repo = "iortcw";
-    rev = version;
-    sha256 = "0g5wgqb1gm34pd05dj2i8nj3qhsz0831p3m7bsgxpjcg9c00jpyw";
-  };
-
-  enableParallelBuilding = true;
-
-  sourceRoot = "${src.name}/SP";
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
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${lib.getInclude SDL2}/include/SDL2"
-    "-I${opusfile.dev}/include/opus"
-  ];
-  NIX_CFLAGS_LINK = [ "-lSDL2" ];
-
-  postInstall = ''
-    for i in `find $out/opt/iortcw -maxdepth 1 -type f -executable`; do
-      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
-    done
-  '';
-
-  meta = with lib; {
-    description = "Single player version of game engine for Return to Castle Wolfenstein";
-    homepage = src.meta.homepage;
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ rjpcasalino ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f085454caa53..c47c76a19619 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13203,9 +13203,8 @@ with pkgs;
 
   ibmcloud-cli = callPackage ../tools/admin/ibmcloud-cli { stdenv = stdenvNoCC; };
 
-  iortcw = callPackage ../games/iortcw { };
   # used as base package for iortcw forks
-  iortcw_sp = callPackage ../games/iortcw/sp.nix { };
+  iortcw_sp = callPackage ../by-name/io/iortcw/sp.nix { };
 
   katagoWithCuda = katago.override {
     backend = "cuda";
