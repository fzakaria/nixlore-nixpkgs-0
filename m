From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] fallout-ce: move to by-name
Date: Fri, 03 Oct 2025 13:57:12 +0000
Message-ID: <448244.patch.0c0c71bec80a@nixpkgs.nixlore.dev>
In-Reply-To: <448244@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244/commits/0c0c71bec80a25d615fdb58ad4255048b31c7890
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fallout-ce/build.nix   | 87 ++++++++++++++++++++++++++
 pkgs/by-name/fa/fallout-ce/package.nix | 30 +++++++++
 pkgs/games/fallout-ce/fallout-ce.nix   | 30 ---------
 pkgs/top-level/all-packages.nix        |  1 -
 4 files changed, 117 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/fa/fallout-ce/build.nix
 create mode 100644 pkgs/by-name/fa/fallout-ce/package.nix
 delete mode 100644 pkgs/games/fallout-ce/fallout-ce.nix

diff --git a/pkgs/by-name/fa/fallout-ce/build.nix b/pkgs/by-name/fa/fallout-ce/build.nix
new file mode 100644
index 000000000000..91792a613d8d
--- /dev/null
+++ b/pkgs/by-name/fa/fallout-ce/build.nix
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
diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
new file mode 100644
index 000000000000..6754fad6a1b5
--- /dev/null
+++ b/pkgs/by-name/fa/fallout-ce/package.nix
@@ -0,0 +1,30 @@
+{
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+}:
+
+callPackage ./build.nix rec {
+  pname = "fallout-ce";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "alexbatalov";
+    repo = "fallout1-ce";
+    rev = "v${version}";
+    hash = "sha256-ZiBoF3SL00sN0QrD3fkWG9SAknumOvzRB1oQJff6ITA=";
+  };
+
+  patches = [
+    # Fix case-sensitive filesystems issue when save/load games
+    (fetchpatch2 {
+      url = "https://github.com/alexbatalov/fallout1-ce/commit/aa3c5c1e3e3f9642d536406b2d8d6b362c9e402f.patch";
+      sha256 = "sha256-quFRbKMS2pNDCNTWc1ZoB3jnB5qzw0b+2OeJUi8IPBc=";
+    })
+  ];
+
+  extraMeta = {
+    description = "Fully working re-implementation of Fallout, with the same original gameplay, engine bugfixes, and some quality of life improvements";
+    homepage = "https://github.com/alexbatalov/fallout1-ce";
+  };
+}
diff --git a/pkgs/games/fallout-ce/fallout-ce.nix b/pkgs/games/fallout-ce/fallout-ce.nix
deleted file mode 100644
index 6754fad6a1b5..000000000000
--- a/pkgs/games/fallout-ce/fallout-ce.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  callPackage,
-  fetchFromGitHub,
-  fetchpatch2,
-}:
-
-callPackage ./build.nix rec {
-  pname = "fallout-ce";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "alexbatalov";
-    repo = "fallout1-ce";
-    rev = "v${version}";
-    hash = "sha256-ZiBoF3SL00sN0QrD3fkWG9SAknumOvzRB1oQJff6ITA=";
-  };
-
-  patches = [
-    # Fix case-sensitive filesystems issue when save/load games
-    (fetchpatch2 {
-      url = "https://github.com/alexbatalov/fallout1-ce/commit/aa3c5c1e3e3f9642d536406b2d8d6b362c9e402f.patch";
-      sha256 = "sha256-quFRbKMS2pNDCNTWc1ZoB3jnB5qzw0b+2OeJUi8IPBc=";
-    })
-  ];
-
-  extraMeta = {
-    description = "Fully working re-implementation of Fallout, with the same original gameplay, engine bugfixes, and some quality of life improvements";
-    homepage = "https://github.com/alexbatalov/fallout1-ce";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8e36b72bd8a..2ec41bd171f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13599,7 +13599,6 @@ with pkgs;
     d2x-rebirth-full
     ;
 
-  fallout-ce = callPackage ../games/fallout-ce/fallout-ce.nix { };
   fallout2-ce = callPackage ../games/fallout-ce/fallout2-ce.nix { };
 
   fltrator = callPackage ../games/fltrator {
