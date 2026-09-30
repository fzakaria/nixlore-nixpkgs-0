From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lsfg-vk-ui: 1.0.0 -> 2.0.0
Date: Wed, 30 Sep 2026 15:52:09 +0000
Message-ID: <568716.patch.3886845b2774@nixpkgs.nixlore.dev>
In-Reply-To: <568716@nixpkgs.nixlore.dev>
References: <568716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568716/commits/3886845b2774e61722a937c15259aa0510164662
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsfg-vk-ui/package.nix | 61 ++++++++++++--------------
 1 file changed, 27 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ls/lsfg-vk-ui/package.nix b/pkgs/by-name/ls/lsfg-vk-ui/package.nix
index a225fc51b5ab..d6adede25992 100644
--- a/pkgs/by-name/ls/lsfg-vk-ui/package.nix
+++ b/pkgs/by-name/ls/lsfg-vk-ui/package.nix
@@ -1,54 +1,47 @@
 {
   lib,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  glib,
-  pango,
-  gdk-pixbuf,
-  gtk4,
-  libadwaita,
+  stdenv,
+  fetchgit,
+  cmake,
+  qt6,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lsfg-vk-ui";
-  version = "1.0.0";
+  version = "2.0.0";
 
-  src = fetchFromGitHub {
-    owner = "PancakeTAS";
-    repo = "lsfg-vk";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-nIyVOil/gHC+5a+sH3vMlcqVhixjJaGWqXbyoh2Nqyw=";
+  src = fetchgit {
+    url = "https://git.lsfg-vk.dev/lsfg-vk.git";
+    tag = finalAttrs.version;
+    hash = "sha256-vp0/adJdVV73C2RFjcEE90KjWiZJQhiqqOlYQ89RG+Y=";
   };
 
-  cargoHash = "sha256-hIQRS/egIDU5Vu/1KWHtpt4S26h+9GadVr+lBAG2LDg=";
-
-  sourceRoot = "source/ui";
-
   nativeBuildInputs = [
-    pkg-config
-    glib
+    cmake
+    qt6.wrapQtAppsHook
   ];
 
-  buildInputs = [
-    pango
-    gdk-pixbuf
-    gtk4
-    libadwaita
+  buildInputs = [ qt6.qtdeclarative ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LSFGVK_MANAGED" true)
+    (lib.cmakeBool "LSFGVK_BUILD_LAYER" false)
+    (lib.cmakeBool "LSFGVK_BUILD_UI" true)
+    (lib.cmakeBool "LSFGVK_BUILD_CLI" false)
   ];
 
-  postInstall = ''
-    install -Dm444 $src/ui/rsc/gay.pancake.lsfg-vk-ui.desktop $out/share/applications/gay.pancake.lsfg-vk-ui.desktop
-    install -Dm444 $src/ui/rsc/icon.png $out/share/icons/hicolor/256x256/apps/gay.pancake.lsfg-vk-ui.png
-  '';
+  __structuredAttrs = true;
+  strictDeps = true;
 
   meta = {
     description = "Graphical configuration interface for lsfg-vk";
-    homepage = "https://github.com/PancakeTAS/lsfg-vk/";
-    changelog = "https://github.com/PancakeTAS/lsfg-vk/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    homepage = "https://lsfg-vk.dev/";
+    license = lib.licenses.cc-by-nc-nd-40;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pabloaul ];
+    maintainers = with lib.maintainers; [
+      Gliczy
+      pabloaul
+    ];
     mainProgram = "lsfg-vk-ui";
   };
 })
