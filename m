From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] shogihome: fix darwin build
Date: Wed, 25 Nov 2026 10:08:34 +0000
Message-ID: <592968.patch.54c957e7eeb5@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/54c957e7eeb552a00884579f673b93b47de5b5ea
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 358f412b7ce71ca821421508175a9683070772b1)
---
 pkgs/by-name/sh/shogihome/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 5949e7e96395..c6e8ffae3ed8 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -3,10 +3,12 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchzip,
   makeWrapper,
   # Both upstream stable and latest releases often stay on EOL Electron.
   electron,
   cacert,
+  darwin,
   makeDesktopItem,
   copyDesktopItems,
   commandLineArgs ? [ ],
@@ -18,6 +20,14 @@
   jq,
 }:
 
+let
+  # electron-builder downloads this icon toolset (JavaScript and WebAssembly) to convert
+  # the app icon for macOS
+  iconsToolset = fetchzip {
+    url = "https://github.com/electron-userland/electron-builder-binaries/releases/download/icons@1.2.3/icons-bundle.tar.gz";
+    hash = "sha256-onqiTAO2NU+obW43RdqUOyR45PqqRFelOborKng0TCs=";
+  };
+in
 buildNpmPackage (finalAttrs: {
   pname = "shogihome";
   version = "1.30.0";
@@ -54,12 +64,19 @@ buildNpmPackage (finalAttrs: {
   // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     # Prevent "unable to get local issuer certificate" error
     NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+    ELECTRON_BUILDER_ICONS_TOOLSET_DIR = iconsToolset;
   };
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    makeWrapper
-    copyDesktopItems
-  ];
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      makeWrapper
+      copyDesktopItems
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Replaces upstream's signMacApp (disabled in postPatch, codesign isn't available in the
+      # sandbox): binaries modified by Electron Fuses must be signed again or the app is killed
+      darwin.autoSignDarwinBinariesHook
+    ];
 
   makeCacheWritable = true;
 
