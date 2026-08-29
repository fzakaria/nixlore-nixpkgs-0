From: "gitRaiku" <raraiku@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nextpnr: 0.10 -> 0.11.1
Date: Sat, 29 Aug 2026 21:30:27 +0000
Message-ID: <557828.patch.5414d6db3541@nixpkgs.nixlore.dev>
In-Reply-To: <557828@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828/commits/5414d6db35419b88a383bb852a8b7c993e27a216
X-GitHub-Login: gitRaiku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |   2 +
 pkgs/by-name/ne/nextpnr/package.nix  | 128 +++++++++++++++++++--------
 pkgs/top-level/all-packages.nix      |   2 +-
 3 files changed, 94 insertions(+), 38 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 34f643ca1fee..b0f6a8debeca 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -186,6 +186,8 @@
 
 - `homebox` v0.26.0 introduced a new, required value to be set, `HBOX_AUTH_API_KEY_PEPPER`. If one is not provided the module will create one, it is recommended that you back this up as it is part of API Key generation and validation.
 
+- `nextpnr` introduced support for the nexus and gatemate architectures. Building support for each individual architecture can be configured using the package parameters.
+
 - Emacs loads the `early-default` library after `early-init.el`.
   Users can add `early-init.el` via `emacs.pkgs.withPackages`
   by packaging `early-init.el` into a library named `early-default`.
diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index bce95847cc2b..68258aeb0ad9 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -10,10 +10,26 @@
   icestorm,
   trellis,
   llvmPackages,
+  prjoxide,
+  qt6,
 
   enableGui ? false,
-  wrapQtAppsHook ? null,
-  qtbase ? null,
+
+  # Notes:
+  # The mistral architecture is excluded as it no longer compiles with the most recent nextpnr
+  # The xilinx uarchitecture is packaged separately due to needing vivado see: nextpnr-xilinx
+  architectures ? [
+    "ice40"
+    "ecp5"
+    "nexus"
+    "generic"
+
+    # The following uarchitectures are under the himbaechel architecture
+    "gowin"
+    "ng-ultra"
+    "gatemate"
+    "example"
+  ],
 }:
 
 let
@@ -28,33 +44,68 @@ let
     rev = "f49f66be674d9857c657930353b867ba94bcbdd7";
     hash = "sha256-B/VmKgMu6f2Y8umE+NgGD5W0FYBIfDcMVwgHocFzreA=";
   };
+
+  prjpeppercorn_src = fetchFromGitHub {
+    owner = "YosysHQ";
+    repo = "prjpeppercorn";
+    tag = "v1.13";
+    hash = "sha256-vlwb/lWVUUdI95GPE887jque7WmNWtBSxSIRcK6k7cU=";
+  };
+
+  uArches = [
+    "gowin"
+    "ng-ultra"
+    "gatemate"
+    "example"
+  ];
+  selectedUArches = lib.intersectLists uArches architectures;
+
+  majorArches = [
+    "ice40"
+    "ecp5"
+    "nexus"
+    "generic"
+    "himbaechel"
+  ];
+  selectedArches = lib.intersectLists majorArches (
+    architectures ++ lib.optional (selectedUArches != [ ]) "himbaechel"
+  );
+
+  hasArch = arch: output: lib.optionals (lib.elem arch selectedArches) output;
+  hasUArch = arch: output: lib.optionals (lib.elem arch selectedUArches) output;
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextpnr";
-  version = "0.10";
+  version = "0.11.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "nextpnr";
     tag = "nextpnr-${finalAttrs.version}";
+    hash = "sha256-Lh4ByqfFKNK641tT33OWaAqjlbBDvtE1AUCQ4mRiWiU=";
     fetchSubmodules = true;
-    hash = "sha256-goHHEvkBw+9s3RHGfQtRaueXRBnoI14TmfGmb+1WPAY=";
+    leaveDotGit = true;
+    postFetch = "rm -rf $out/.git";
   };
 
-  # Don't use #embed macro for chipdb binary embeddings - otherwise getting spurious type narrowing errors.
-  # Maybe related to: https://github.com/llvm/llvm-project/issues/119256
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "check_cxx_compiler_hash_embed(HAS_HASH_EMBED CXX_FLAGS_HASH_EMBED)" ""
-  '';
+  checkValidArch =
+    if selectedArches == [ ] then
+      lib.throw ''
+        No valid architecture selected! Please enable at least one of the following
+          [ ice40 ecp5 nexus generic gowin ng-ultra gatemate example ]
+      ''
+    else
+      "";
 
   nativeBuildInputs = [
     cmake
     python3
   ]
   ++ lib.optionals enableGui [
-    wrapQtAppsHook
+    qt6.wrapQtAppsHook
+    qt6.qtbase.dev
   ];
 
   buildInputs = [
@@ -63,44 +114,44 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.apycula
   ]
   ++ lib.optionals enableGui [
-    qtbase
+    qt6.qtbase
+    qt6.qtwayland
   ]
-  ++ lib.optionals stdenv.cc.isClang [
-    llvmPackages.openmp
-  ];
+  ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "CURRENT_GIT_VERSION" finalAttrs.src.tag)
-    (lib.cmakeFeature "ARCH" "generic;ice40;ecp5;himbaechel")
+    (lib.cmakeFeature "CURRENT_GIT_VERSION" finalAttrs.version)
+    (lib.cmakeFeature "ARCH" (lib.strings.concatStringsSep ";" selectedArches))
     (lib.cmakeBool "BUILD_TESTS" true)
+    (lib.cmakeBool "USE_OPENMP" true)
+
+    (lib.cmakeBool "BUILD_GUI" enableGui)
+  ]
+  ++ hasArch "ice40" [
     (lib.cmakeFeature "ICESTORM_INSTALL_PREFIX" icestorm.outPath)
+  ]
+  ++ hasArch "ecp5" [
     (lib.cmakeFeature "TRELLIS_INSTALL_PREFIX" trellis.outPath)
     (lib.cmakeFeature "TRELLIS_LIBDIR" "${lib.getLib trellis}/lib/trellis")
-    (lib.cmakeFeature "GOWIN_BBA_EXECUTABLE" (lib.getExe' python3Packages.apycula "gowin_bba"))
-    (lib.cmakeBool "USE_OPENMP" true)
-
-    # gatemate excluded due to non-reproducible build https://github.com/YosysHQ/prjpeppercorn/issues/9
-    # xilinx excluded due to needing vivado https://github.com/f4pga/prjxray?tab=readme-ov-file#step-1
-    (lib.cmakeFeature "HIMBAECHEL_UARCH" "example;gowin;ng-ultra")
-
+  ]
+  ++ hasArch "nexus" [
+    (lib.cmakeFeature "OXIDE_INSTALL_PREFIX" prjoxide.outPath)
+  ]
+  ++ hasArch "himbaechel" [
+    (lib.cmakeFeature "HIMBAECHEL_UARCH" (lib.strings.concatStringsSep ";" selectedUArches))
+  ]
+  ++ hasUArch "gowin" [
     (lib.cmakeFeature "HIMBAECHEL_GOWIN_DEVICES" "all")
+  ]
+  ++ hasUArch "ng-ultra" [
     (lib.cmakeFeature "HIMBAECHEL_PRJBEYOND_DB" prjbeyond_src.outPath)
-    # https://github.com/YosysHQ/nextpnr/issues/1578
-    # `Compatibility with CMake < 3.5 has been removed from CMake.`
-    # "CMAKE_POLICY_VERSION_MINIMUM=3.5"
-
-    (lib.cmakeBool "BUILD_GUI" enableGui)
+  ]
+  ++ hasUArch "gatemate" [
+    (lib.cmakeFeature "HIMBAECHEL_PEPPERCORN_PATH" prjpeppercorn_src.outPath)
   ];
 
   doCheck = true;
 
-  postFixup = lib.optionalString enableGui ''
-    wrapQtApp $out/bin/nextpnr-generic
-    wrapQtApp $out/bin/nextpnr-ice40
-    wrapQtApp $out/bin/nextpnr-ecp5
-    wrapQtApp $out/bin/nextpnr-himbaechel
-  '';
-
   strictDeps = true;
 
   meta = {
@@ -109,6 +160,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/YosysHQ/nextpnr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.isc;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ thoughtpolice ];
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      gitRaiku
+    ];
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 291cd92075ad..2baecab70d48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3942,7 +3942,7 @@ with pkgs;
   buildNimSbom = callPackage ../build-support/build-nim-sbom.nix { };
   nimOverrides = callPackage ./nim-overrides.nix { };
 
-  nextpnrWithGui = libsForQt5.callPackage ../by-name/ne/nextpnr/package.nix {
+  nextpnrWithGui = callPackage ../by-name/ne/nextpnr/package.nix {
     enableGui = true;
   };
 
