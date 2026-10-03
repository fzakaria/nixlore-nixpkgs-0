From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for 3D printing applications
Date: Sat, 03 Oct 2026 13:44:14 +0000
Message-ID: <569819.patch.3e6084d77248@nixpkgs.nixlore.dev>
In-Reply-To: <569819@nixpkgs.nixlore.dev>
References: <569819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569819/commits/3e6084d77248b0aedba12f5f60d5958dbe69908d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambu-studio/package.nix | 4 ++--
 pkgs/by-name/or/orca-slicer/package.nix  | 4 ++--
 pkgs/by-name/pr/prusa-slicer/package.nix | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index a1ecd28f0552..83bd5fcbc75b 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -36,7 +36,7 @@
   openvdb,
   openexr,
   opencv,
-  systemd,
+  systemdLibs,
   onetbb,
   webkitgtk_4_1,
   wxwidgets_3_1,
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     libharu
     opencv
   ]
-  ++ lib.optionals withSystemd [ systemd ]
+  ++ lib.optionals withSystemd [ systemdLibs ]
   ++ finalAttrs.checkInputs;
 
   patches = [
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 50cbdeffc260..3137dadd4922 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -33,7 +33,7 @@
   opencascade-occt_7_6,
   openvdb,
   opencv,
-  systemd,
+  systemdLibs,
   onetbb,
   webkitgtk_4_1,
   wxwidgets_3_3,
@@ -127,7 +127,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     opencv.cxxdev
     libnoise
   ]
-  ++ lib.optionals withSystemd [ systemd ]
+  ++ lib.optionals withSystemd [ systemdLibs ]
   ++ finalAttrs.checkInputs;
 
   patches = [
diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index be48844582c6..5a693b0d909e 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -36,8 +36,8 @@
   catch2_3,
   webkitgtk_4_1,
   ctestCheckHook,
-  withSystemd ? lib.meta.availableOn clangStdenv.hostPlatform systemd,
-  systemd,
+  withSystemd ? lib.meta.availableOn clangStdenv.hostPlatform systemdLibs,
+  systemdLibs,
   udevCheckHook,
   z3,
   nix-update-script,
@@ -155,7 +155,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     nlohmann_json
   ]
   ++ lib.optionals withSystemd [
-    systemd
+    systemdLibs
   ];
 
   strictDeps = true;
