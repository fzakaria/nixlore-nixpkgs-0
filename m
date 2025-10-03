From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fallout2-ce: move to by-name
Date: Fri, 03 Oct 2025 13:57:13 +0000
Message-ID: <448244.patch.850a703a9aed@nixpkgs.nixlore.dev>
In-Reply-To: <448244@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244/commits/850a703a9aededdb5d571d6b8de2a99ce74477c9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fallout2-ce/build.nix   | 87 +++++++++++++++++++++++++
 pkgs/by-name/fa/fallout2-ce/package.nix | 33 ++++++++++
 pkgs/games/fallout-ce/build.nix         | 87 -------------------------
 pkgs/games/fallout-ce/fallout2-ce.nix   | 33 ----------
 pkgs/top-level/all-packages.nix         |  2 -
 5 files changed, 120 insertions(+), 122 deletions(-)
 create mode 100644 pkgs/by-name/fa/fallout2-ce/build.nix
 create mode 100644 pkgs/by-name/fa/fallout2-ce/package.nix
 delete mode 100644 pkgs/games/fallout-ce/build.nix
 delete mode 100644 pkgs/games/fallout-ce/fallout2-ce.nix

diff --git a/pkgs/by-name/fa/fallout2-ce/build.nix b/pkgs/by-name/fa/fallout2-ce/build.nix
new file mode 100644
index 000000000000..91792a613d8d
--- /dev/null
+++ b/pkgs/by-name/fa/fallout2-ce/build.nix
@@ -0,0 +1,87 @@
+{
+  cmake,
+  fpattern,
+  lib,
+  SDL2,
+  stdenv,
+  writeShellScript,
+
+  extraBuildInputs ? [ ],
+  extraMeta,
+  patches,
+  pname,
+  version,
+  src,
+}:
+
+let
+  launcher = writeShellScript "${pname}" ''
+    set -eu
+    assetDir="''${XDG_DATA_HOME:-$HOME/.local/share}/${pname}"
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
+    exec @out@/libexec/${pname} "$@"
+  '';
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    patches
+    ;
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ SDL2 ] ++ extraBuildInputs;
+  hardeningDisable = [ "format" ];
+  cmakeBuildType = "RelWithDebInfo";
+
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
+      license = licenses.sustainableUse;
+      maintainers = with maintainers; [ hughobrien ];
+      platforms = platforms.linux;
+    }
+    // extraMeta;
+}
diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
new file mode 100644
index 000000000000..396ffb1394dc
--- /dev/null
+++ b/pkgs/by-name/fa/fallout2-ce/package.nix
@@ -0,0 +1,33 @@
+{
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  zlib,
+}:
+
+callPackage ./build.nix rec {
+  pname = "fallout2-ce";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "alexbatalov";
+    repo = "fallout2-ce";
+    rev = "v${version}";
+    hash = "sha256-r1pnmyuo3uw2R0x9vGScSHIVNA6t+txxABzgHkUEY5U=";
+  };
+
+  patches = [
+    # Fix case-sensitive filesystems issue when save/load games
+    (fetchpatch2 {
+      url = "https://github.com/alexbatalov/fallout2-ce/commit/d843a662b3ceaf01ac363e9abb4bfceb8b805c36.patch";
+      sha256 = "sha256-r4sfl1JolWRNd2xcf4BMCxZw3tbN21UJW4TdyIbQzgs=";
+    })
+  ];
+
+  extraBuildInputs = [ zlib ];
+
+  extraMeta = {
+    description = "Fully working re-implementation of Fallout 2, with the same original gameplay, engine bugfixes, and some quality of life improvements";
+    homepage = "https://github.com/alexbatalov/fallout2-ce";
+  };
+}
diff --git a/pkgs/games/fallout-ce/build.nix b/pkgs/games/fallout-ce/build.nix
deleted file mode 100644
index 91792a613d8d..000000000000
--- a/pkgs/games/fallout-ce/build.nix
+++ /dev/null
@@ -1,87 +0,0 @@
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
-      maintainers = with maintainers; [ hughobrien ];
-      platforms = platforms.linux;
-    }
-    // extraMeta;
-}
diff --git a/pkgs/games/fallout-ce/fallout2-ce.nix b/pkgs/games/fallout-ce/fallout2-ce.nix
deleted file mode 100644
index 396ffb1394dc..000000000000
--- a/pkgs/games/fallout-ce/fallout2-ce.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  callPackage,
-  fetchFromGitHub,
-  fetchpatch2,
-  zlib,
-}:
-
-callPackage ./build.nix rec {
-  pname = "fallout2-ce";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "alexbatalov";
-    repo = "fallout2-ce";
-    rev = "v${version}";
-    hash = "sha256-r1pnmyuo3uw2R0x9vGScSHIVNA6t+txxABzgHkUEY5U=";
-  };
-
-  patches = [
-    # Fix case-sensitive filesystems issue when save/load games
-    (fetchpatch2 {
-      url = "https://github.com/alexbatalov/fallout2-ce/commit/d843a662b3ceaf01ac363e9abb4bfceb8b805c36.patch";
-      sha256 = "sha256-r4sfl1JolWRNd2xcf4BMCxZw3tbN21UJW4TdyIbQzgs=";
-    })
-  ];
-
-  extraBuildInputs = [ zlib ];
-
-  extraMeta = {
-    description = "Fully working re-implementation of Fallout 2, with the same original gameplay, engine bugfixes, and some quality of life improvements";
-    homepage = "https://github.com/alexbatalov/fallout2-ce";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ec41bd171f7..51a1cc5f3dad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13599,8 +13599,6 @@ with pkgs;
     d2x-rebirth-full
     ;
 
-  fallout2-ce = callPackage ../games/fallout-ce/fallout2-ce.nix { };
-
   fltrator = callPackage ../games/fltrator {
     fltk = fltk-minimal;
   };
