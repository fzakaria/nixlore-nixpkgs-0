From: "3L0C" <141392286+3L0C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadlock-mod-manager: 1.0.0 -> 1.1.0
Date: Thu, 13 Aug 2026 19:55:49 +0000
Message-ID: <552400.patch.a41a0f617d10@nixpkgs.nixlore.dev>
In-Reply-To: <552400@nixpkgs.nixlore.dev>
References: <552400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552400/commits/a41a0f617d10517d6c0849d9ebb97829c007abf6
X-GitHub-Login: 3L0C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-code Opus 5
---
 .../de/deadlock-mod-manager/no-updater-artifacts.patch | 10 +++++-----
 pkgs/by-name/de/deadlock-mod-manager/package.nix       |  8 +++++---
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/de/deadlock-mod-manager/no-updater-artifacts.patch b/pkgs/by-name/de/deadlock-mod-manager/no-updater-artifacts.patch
index 6a10e7042dac..8779e94e65ae 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/no-updater-artifacts.patch
+++ b/pkgs/by-name/de/deadlock-mod-manager/no-updater-artifacts.patch
@@ -1,12 +1,12 @@
 diff --git a/apps/desktop/src-tauri/tauri.conf.json b/apps/desktop/src-tauri/tauri.conf.json
-index ed05fce..e1649e0 100644
+index 8aefc78..e56ddba 100644
 --- a/apps/desktop/src-tauri/tauri.conf.json
 +++ b/apps/desktop/src-tauri/tauri.conf.json
-@@ -31,7 +31,6 @@
-       }
-     },
+@@ -26,7 +26,6 @@
+   },
+   "bundle": {
      "active": true,
 -    "createUpdaterArtifacts": true,
      "targets": ["deb", "rpm"],
      "icon": [
-       "icons/32x32.png",
\ No newline at end of file
+       "icons/32x32.png",
diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 229590d9acc5..eeeb6f28e492 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -8,6 +8,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   pkg-config,
+  protobuf,
   wrapGAppsHook3,
   desktop-file-utils,
   webkitgtk_4_1,
@@ -27,19 +28,19 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deadlock-mod-manager";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "deadlock-mod-manager";
     repo = "deadlock-mod-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tSOSjapAlAd63Xkc+MNFVKn1k4+AtW3w3GhicRTV9Pg=";
+    hash = "sha256-TqMChiww+Do16T3rJDkRIjILg/DuWx0tphGeQiMSHkA=";
   };
 
   cargoRoot = "apps/desktop";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-x0lhn8nAV9xTgWbRAabJscATSCNpkKpzWvdnuZ4BEvw=";
+  cargoHash = "sha256-/Y0f0FRv3DNfoxAbf9FGLTQ6ZplGrD40HRpHf1qsMDE=";
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpmConfigHook
     pnpm_11
     pkg-config
+    protobuf
     wrapGAppsHook3
   ];
 
