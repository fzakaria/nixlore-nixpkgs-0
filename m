From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] scenefx: merge versions
Date: Thu, 13 Aug 2026 09:14:31 +0000
Message-ID: <552219.patch.6565609a5342@nixpkgs.nixlore.dev>
In-Reply-To: <552219@nixpkgs.nixlore.dev>
References: <552219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552219/commits/6565609a5342da8bd17d5326016adf76e34984d9
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenefx/package.nix           |  80 +++++++++++++
 .../development/libraries/scenefx/default.nix | 106 ------------------
 pkgs/top-level/all-packages.nix               |   6 -
 3 files changed, 80 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/sc/scenefx/package.nix
 delete mode 100644 pkgs/development/libraries/scenefx/default.nix

diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
new file mode 100644
index 000000000000..b7d9879e3f11
--- /dev/null
+++ b/pkgs/by-name/sc/scenefx/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  wlroots_0_20,
+  scdoc,
+  pkg-config,
+  wayland,
+  libdrm,
+  libxkbcommon,
+  pixman,
+  wayland-protocols,
+  lcms2,
+  libGL,
+  libgbm,
+  libxcb,
+  libxcb-wm,
+  validatePkgConfig,
+  testers,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scenefx";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "wlrfx";
+    repo = "scenefx";
+    tag = finalAttrs.version;
+    hash = "sha256-vUjLG6eubEhJJVa9LPygIcVmNoHwYbSUTJcWEcbxnU4=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    validatePkgConfig
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libdrm
+    libGL
+    libgbm
+    libxcb
+    libxcb-wm
+    libxkbcommon
+    pixman
+    wayland
+    wayland-protocols
+    wlroots_0_20
+    lcms2
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Drop-in replacement for the wlroots scene API that allows wayland compositors to render surfaces with eye-candy effects";
+    homepage = finalAttrs.src.meta.homepage;
+    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      swarsel
+      yvnth
+    ];
+
+    mainProgram = "scenefx";
+    pkgConfigModules = [ "scenefx" ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/libraries/scenefx/default.nix b/pkgs/development/libraries/scenefx/default.nix
deleted file mode 100644
index de3618403a86..000000000000
--- a/pkgs/development/libraries/scenefx/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  wlroots_0_19,
-  wlroots_0_20,
-  scdoc,
-  pkg-config,
-  wayland,
-  libdrm,
-  libxkbcommon,
-  pixman,
-  wayland-protocols,
-  libGL,
-  libgbm,
-  libxcb,
-  libxcb-wm,
-  lcms2,
-  validatePkgConfig,
-  testers,
-  wayland-scanner,
-}:
-
-let
-  generic =
-    {
-      version,
-      hash,
-      wlroots,
-      extraBuildInputs ? [ ],
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      __structuredAttrs = true;
-      pname = "scenefx";
-      inherit version;
-
-      src = fetchFromGitHub {
-        owner = "wlrfx";
-        repo = "scenefx";
-        tag = finalAttrs.version;
-        inherit hash;
-      };
-
-      strictDeps = true;
-      depsBuildBuild = [ pkg-config ];
-
-      nativeBuildInputs = [
-        meson
-        ninja
-        pkg-config
-        scdoc
-        validatePkgConfig
-        wayland-scanner
-      ];
-
-      buildInputs = [
-        libdrm
-        libGL
-        libxkbcommon
-        libgbm
-        libxcb
-        libxcb-wm
-        pixman
-        wayland
-        wayland-protocols
-        wlroots
-      ]
-      ++ extraBuildInputs;
-
-      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-      meta = {
-        description = "Drop-in replacement for the wlroots scene API that allows wayland compositors to render surfaces with eye-candy effects";
-        homepage = "https://github.com/wlrfx/scenefx";
-        changelog = "https://github.com/wlrfx/scenefx/releases/tag/${finalAttrs.version}";
-        license = lib.licenses.mit;
-        maintainers = with lib.maintainers; [
-          swarsel
-          yvnth
-        ];
-
-        mainProgram = "scenefx";
-        pkgConfigModules = [ "scenefx-${lib.versions.majorMinor finalAttrs.version}" ];
-        platforms = lib.platforms.all;
-      };
-    });
-
-in
-rec {
-  scenefx_0_4 = generic {
-    version = "0.4.1";
-    hash = "sha256-XD5EcquaHBg5spsN06fPHAjVCb1vOMM7oxmjZZ/PxIE=";
-    wlroots = wlroots_0_19;
-  };
-
-  scenefx_0_5 = generic {
-    version = "0.5";
-    hash = "sha256-vUjLG6eubEhJJVa9LPygIcVmNoHwYbSUTJcWEcbxnU4=";
-    wlroots = wlroots_0_20;
-    extraBuildInputs = [ lcms2 ];
-  };
-
-  scenefx = scenefx_0_5;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec53a72e5932..02a0196a3b24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8798,12 +8798,6 @@ with pkgs;
     wlroots_0_20
     ;
 
-  inherit (callPackages ../development/libraries/scenefx { })
-    scenefx_0_4
-    scenefx_0_5
-    scenefx
-    ;
-
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
   ikiwiki = callPackage ../applications/misc/ikiwiki {
