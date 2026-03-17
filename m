From: "huanghunr" <huanghunr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] blutter: fix writable runtime state and wrapper environment
Date: Tue, 17 Mar 2026 11:11:09 +0000
Message-ID: <500699.patch.95ce68ea47e8@nixpkgs.nixlore.dev>
In-Reply-To: <500699@nixpkgs.nixlore.dev>
References: <500699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500699/commits/95ce68ea47e88b436915d7eae769aee5cd652f0a
X-GitHub-Login: huanghunr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blutter/package.nix | 124 +++++++++++++++-------------
 1 file changed, 68 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/bl/blutter/package.nix b/pkgs/by-name/bl/blutter/package.nix
index 5deaee120136..122d08108f87 100644
--- a/pkgs/by-name/bl/blutter/package.nix
+++ b/pkgs/by-name/bl/blutter/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  makeWrapper,
   python3,
   runCommand,
   git,
@@ -14,6 +13,38 @@
   capstone,
 }:
 
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      pyelftools
+      requests
+    ]
+  );
+
+  pkgConfigPath = lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
+    icu
+    capstone
+  ];
+
+  cmakePrefixPath = lib.makeSearchPath "" [
+    (lib.getDev icu)
+    (lib.getLib icu)
+    (lib.getDev capstone)
+    (lib.getLib capstone)
+  ];
+
+  cmakeLibraryPath = lib.makeLibraryPath [
+    icu
+    capstone
+  ];
+
+  cmakeIncludePath = lib.makeSearchPathOutput "dev" "include" [
+    icu
+    capstone
+  ];
+
+  capstoneCompatInclude = "${lib.getDev capstone}/include/capstone";
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "blutter";
   version = "0-unstable-2026-03-17";
@@ -25,8 +56,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-88ErOUjzXrUtxpK7wmoo2nhyByf5mU+f3BbScI3BsCA=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
   installPhase = ''
     runHook preInstall
 
@@ -35,64 +64,47 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     chmod -R u+w $out/share/blutter
 
     mkdir -p $out/bin
-    makeWrapper ${
-      python3.withPackages (
-        ps: with ps; [
-          pyelftools
-          requests
-        ]
-      )
-    }/bin/python $out/bin/blutter \
-      --add-flags "$out/share/blutter/blutter.py" \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          git
-          cmake
-          ninja
-          pkg-config
-          gcc
-        ]
-      } \
-      --prefix PKG_CONFIG_PATH : ${
-        lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
-          icu
-          capstone
-        ]
-      } \
-      --prefix CMAKE_PREFIX_PATH : ${
-        lib.makeSearchPath "" [
-          (lib.getDev icu)
-          (lib.getLib icu)
-          (lib.getDev capstone)
-          (lib.getLib capstone)
-        ]
-      } \
-      --prefix CMAKE_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          icu
-          capstone
-        ]
-      } \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          icu
-          capstone
-        ]
-      } \
-      --prefix CMAKE_INCLUDE_PATH : ${
-        lib.makeSearchPathOutput "dev" "include" [
-          icu
-          capstone
-        ]
-      } \
-      --set ICU_ROOT ${lib.getDev icu} \
-      --run 'export CPPFLAGS="-I${lib.getDev capstone}/include/capstone ''${CPPFLAGS:-}"' \
-      --run 'export CXXFLAGS="-I${lib.getDev capstone}/include/capstone ''${CXXFLAGS:-}"'
+    cat > $out/bin/blutter <<'EOF'
+    #!${stdenvNoCC.shell}
+    set -euo pipefail
+
+    stateRoot="''${XDG_STATE_HOME:-$HOME/.local/state}/blutter"
+    workDir="$stateRoot/${finalAttrs.version}"
+
+    if [ ! -d "$workDir" ]; then
+      mkdir -p "$stateRoot"
+      cp -r "${placeholder "out"}/share/blutter" "$workDir"
+      chmod -R u+w "$workDir"
+    fi
+
+    export PATH="${
+      lib.makeBinPath [
+        git
+        cmake
+        ninja
+        pkg-config
+        gcc
+      ]
+    }:$PATH"
+    export PKG_CONFIG_PATH="${pkgConfigPath}''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
+    export CMAKE_PREFIX_PATH="${cmakePrefixPath}''${CMAKE_PREFIX_PATH:+:$CMAKE_PREFIX_PATH}"
+    export CMAKE_LIBRARY_PATH="${cmakeLibraryPath}''${CMAKE_LIBRARY_PATH:+:$CMAKE_LIBRARY_PATH}"
+    export CMAKE_INCLUDE_PATH="${cmakeIncludePath}''${CMAKE_INCLUDE_PATH:+:$CMAKE_INCLUDE_PATH}"
+    export LD_LIBRARY_PATH="${cmakeLibraryPath}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+    export ICU_ROOT="${lib.getDev icu}"
+    export CPPFLAGS="-I${capstoneCompatInclude} ''${CPPFLAGS:-}"
+    export CXXFLAGS="-I${capstoneCompatInclude} ''${CXXFLAGS:-}"
+
+    exec "${pythonEnv}/bin/python" "$workDir/blutter.py" "$@"
+    EOF
+    chmod +x $out/bin/blutter
 
     runHook postInstall
   '';
 
   passthru.tests.smoke = runCommand "blutter-smoke" { } ''
+    export HOME="$TMPDIR"
+    export XDG_STATE_HOME="$TMPDIR/.local/state"
     ${finalAttrs.finalPackage}/bin/blutter --help >/dev/null
     touch $out
   '';
