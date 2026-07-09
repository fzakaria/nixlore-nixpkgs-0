From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] scenefx: split into scenefx_0_4 and scenefx_0_5
Date: Thu, 09 Jul 2026 12:27:01 +0000
Message-ID: <539969.patch.e69e968e3445@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969/commits/e69e968e3445c81703ac8896c9629528af6cb9d3
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenefx/package.nix           |  72 -------------
 .../development/libraries/scenefx/default.nix | 100 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 +
 3 files changed, 105 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/sc/scenefx/package.nix
 create mode 100644 pkgs/development/libraries/scenefx/default.nix

diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
deleted file mode 100644
index 0b0466ea1f43..000000000000
--- a/pkgs/by-name/sc/scenefx/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  wlroots_0_19,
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
-  validatePkgConfig,
-  testers,
-  wayland-scanner,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "scenefx";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "wlrfx";
-    repo = "scenefx";
-    tag = finalAttrs.version;
-    hash = "sha256-XD5EcquaHBg5spsN06fPHAjVCb1vOMM7oxmjZZ/PxIE=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [ pkg-config ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    scdoc
-    validatePkgConfig
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    libdrm
-    libGL
-    libxkbcommon
-    libgbm
-    libxcb
-    libxcb-wm
-    pixman
-    wayland
-    wayland-protocols
-    wlroots_0_19
-  ];
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "Drop-in replacement for the wlroots scene API that allows wayland compositors to render surfaces with eye-candy effects";
-    homepage = "https://github.com/wlrfx/scenefx";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "scenefx";
-    pkgConfigModules = [ "scenefx" ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/libraries/scenefx/default.nix b/pkgs/development/libraries/scenefx/default.nix
new file mode 100644
index 000000000000..7a53a97b3baf
--- /dev/null
+++ b/pkgs/development/libraries/scenefx/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  wlroots_0_19,
+  wlroots_0_20,
+  scdoc,
+  pkg-config,
+  wayland,
+  libdrm,
+  libxkbcommon,
+  pixman,
+  wayland-protocols,
+  libGL,
+  libgbm,
+  libxcb,
+  libxcb-wm,
+  lcms2,
+  validatePkgConfig,
+  testers,
+  wayland-scanner,
+}:
+
+let
+  generic =
+    {
+      version,
+      hash,
+      wlroots,
+      extraBuildInputs ? [ ],
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      __structuredAttrs = true;
+      pname = "scenefx";
+      inherit version;
+
+      src = fetchFromGitHub {
+        owner = "wlrfx";
+        repo = "scenefx";
+        tag = finalAttrs.version;
+        inherit hash;
+      };
+
+      strictDeps = true;
+      depsBuildBuild = [ pkg-config ];
+
+      nativeBuildInputs = [
+        meson
+        ninja
+        pkg-config
+        scdoc
+        validatePkgConfig
+        wayland-scanner
+      ];
+
+      buildInputs = [
+        libdrm
+        libGL
+        libxkbcommon
+        libgbm
+        libxcb
+        libxcb-wm
+        pixman
+        wayland
+        wayland-protocols
+        wlroots
+      ]
+      ++ extraBuildInputs;
+
+      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+      meta = {
+        description = "Drop-in replacement for the wlroots scene API that allows wayland compositors to render surfaces with eye-candy effects";
+        homepage = "https://github.com/wlrfx/scenefx";
+        changelog = "https://github.com/wlrfx/scenefx/releases/tag/${finalAttrs.version}";
+        license = lib.licenses.mit;
+        maintainers = [ ];
+        mainProgram = "scenefx";
+        pkgConfigModules = [ "scenefx-${lib.versions.majorMinor finalAttrs.version}" ];
+        platforms = lib.platforms.all;
+      };
+    });
+
+in
+{
+  scenefx_0_4 = generic {
+    version = "0.4.1";
+    hash = "sha256-XD5EcquaHBg5spsN06fPHAjVCb1vOMM7oxmjZZ/PxIE=";
+    wlroots = wlroots_0_19;
+  };
+
+  scenefx_0_5 = generic {
+    version = "0.5";
+    hash = "sha256-vUjLG6eubEhJJVa9LPygIcVmNoHwYbSUTJcWEcbxnU4=";
+    wlroots = wlroots_0_20;
+    extraBuildInputs = [ lcms2 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2df4931b1f0e..44b52319a4d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8859,6 +8859,11 @@ with pkgs;
     wlroots_0_20
     ;
 
+  inherit (callPackages ../development/libraries/scenefx { })
+    scenefx_0_4
+    scenefx_0_5
+    ;
+
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
   ikiwiki = callPackage ../applications/misc/ikiwiki {
