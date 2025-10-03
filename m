From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fallout2-ce: refactor into single file
Date: Fri, 03 Oct 2025 13:57:18 +0000
Message-ID: <448244.patch.b76bb6abcb0d@nixpkgs.nixlore.dev>
In-Reply-To: <448244@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244/commits/b76bb6abcb0d9794d97a931b528c676c0e5a3e86
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fallout2-ce/build.nix   | 90 -------------------------
 pkgs/by-name/fa/fallout2-ce/package.nix | 83 +++++++++++++++++++++--
 2 files changed, 76 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/by-name/fa/fallout2-ce/build.nix

diff --git a/pkgs/by-name/fa/fallout2-ce/build.nix b/pkgs/by-name/fa/fallout2-ce/build.nix
deleted file mode 100644
index 4d1de515ac5a..000000000000
--- a/pkgs/by-name/fa/fallout2-ce/build.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  cmake,
-  fpattern,
-  lib,
-  SDL2,
-  stdenv,
-  writeShellScript,
-
-  extraBuildInputs ? [ ],
-  extraMeta,
-  patches,
-  pname,
-  version,
-  src,
-}:
-
-let
-  launcher = writeShellScript "${pname}" ''
-    set -eu
-    assetDir="''${XDG_DATA_HOME:-$HOME/.local/share}/${pname}"
-    [ -d "$assetDir" ] || mkdir -p "$assetDir"
-    cd "$assetDir"
-
-    notice=0 fault=0
-    requiredFiles=(master.dat critter.dat)
-    for f in "''${requiredFiles[@]}"; do
-      if [ ! -f "$f" ]; then
-        echo "Required file $f not found in $PWD, note the files are case-sensitive"
-        notice=1 fault=1
-      fi
-    done
-
-    if [ ! -d "data/sound/music" ]; then
-      echo "data/sound/music directory not found in $PWD. This may prevent in-game music from functioning."
-      notice=1
-    fi
-
-    if [ $notice -ne 0 ]; then
-      echo "Please reference the installation instructions at https://github.com/alexbatalov/fallout2-ce"
-    fi
-
-    if [ $fault -ne 0 ]; then
-      exit $fault;
-    fi
-
-    exec @out@/libexec/${pname} "$@"
-  '';
-in
-stdenv.mkDerivation {
-  inherit
-    pname
-    version
-    src
-    patches
-    ;
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ SDL2 ] ++ extraBuildInputs;
-  hardeningDisable = [ "format" ];
-  cmakeBuildType = "RelWithDebInfo";
-
-  postPatch = ''
-    substituteInPlace third_party/fpattern/CMakeLists.txt \
-      --replace "FetchContent_Populate" "#FetchContent_Populate" \
-      --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include" \
-      --replace "$/nix/" "/nix/"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D ${pname} $out/libexec/${pname}
-    install -D ${launcher} $out/bin/${pname}
-    substituteInPlace $out/bin/${pname} --subst-var out
-
-    runHook postInstall
-  '';
-
-  meta =
-    with lib;
-    {
-      license = licenses.sustainableUse;
-      maintainers = with maintainers; [
-        hughobrien
-        iedame
-      ];
-      platforms = platforms.linux;
-    }
-    // extraMeta;
-}
diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
index 396ffb1394dc..969ac95ed589 100644
--- a/pkgs/by-name/fa/fallout2-ce/package.nix
+++ b/pkgs/by-name/fa/fallout2-ce/package.nix
@@ -1,11 +1,49 @@
 {
-  callPackage,
+  cmake,
   fetchFromGitHub,
   fetchpatch2,
+  fpattern,
+  lib,
+  SDL2,
+  stdenv,
+  writeShellScript,
   zlib,
 }:
 
-callPackage ./build.nix rec {
+let
+  launcher = writeShellScript "fallout2-ce" ''
+    set -eu
+    assetDir="''${XDG_DATA_HOME:-$HOME/.local/share}/fallout2-ce"
+    [ -d "$assetDir" ] || mkdir -p "$assetDir"
+    cd "$assetDir"
+
+    notice=0 fault=0
+    requiredFiles=(master.dat critter.dat)
+    for f in "''${requiredFiles[@]}"; do
+      if [ ! -f "$f" ]; then
+        echo "Required file $f not found in $PWD, note the files are case-sensitive"
+        notice=1 fault=1
+      fi
+    done
+
+    if [ ! -d "data/sound/music" ]; then
+      echo "data/sound/music directory not found in $PWD. This may prevent in-game music from functioning."
+      notice=1
+    fi
+
+    if [ $notice -ne 0 ]; then
+      echo "Please reference the installation instructions at https://github.com/alexbatalov/fallout2-ce"
+    fi
+
+    if [ $fault -ne 0 ]; then
+      exit $fault;
+    fi
+
+    exec @out@/libexec/fallout2-ce "$@"
+  '';
+in
+
+stdenv.mkDerivation rec {
   pname = "fallout2-ce";
   version = "1.3.0";
 
@@ -24,10 +62,41 @@ callPackage ./build.nix rec {
     })
   ];
 
-  extraBuildInputs = [ zlib ];
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    SDL2
+    zlib
+  ];
+  hardeningDisable = [ "format" ];
+  cmakeBuildType = "RelWithDebInfo";
 
-  extraMeta = {
-    description = "Fully working re-implementation of Fallout 2, with the same original gameplay, engine bugfixes, and some quality of life improvements";
-    homepage = "https://github.com/alexbatalov/fallout2-ce";
-  };
+  postPatch = ''
+    substituteInPlace third_party/fpattern/CMakeLists.txt \
+      --replace "FetchContent_Populate" "#FetchContent_Populate" \
+      --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include" \
+      --replace "$/nix/" "/nix/"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ${pname} $out/libexec/${pname}
+    install -D ${launcher} $out/bin/${pname}
+    substituteInPlace $out/bin/${pname} --subst-var out
+
+    runHook postInstall
+  '';
+
+  meta =
+    with lib;
+    {
+      description = "Fully working re-implementation of Fallout 2, with the same original gameplay, engine bugfixes, and some quality of life improvements";
+      homepage = "https://github.com/alexbatalov/fallout2-ce";
+      license = licenses.sustainableUse;
+      maintainers = with maintainers; [
+        hughobrien
+        iedame
+      ];
+      platforms = platforms.linux;
+    };
 }
