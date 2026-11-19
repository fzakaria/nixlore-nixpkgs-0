From: "KeksNino" <KeksNino@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] equibop: 3.2.2 -> 3.3.4
Date: Thu, 19 Nov 2026 20:37:56 +0000
Message-ID: <590586.patch.8fae806ed8ee@nixpkgs.nixlore.dev>
In-Reply-To: <590586@nixpkgs.nixlore.dev>
References: <590586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590586/commits/8fae806ed8ee7f0ac7639c0ee16843ea821839ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c9fb1b18e2c0e8801fad429ca04baaf9eb88fbc)
---
 pkgs/by-name/eq/equibop/node-modules.nix |  4 ++--
 pkgs/by-name/eq/equibop/package.nix      | 14 ++++----------
 2 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/eq/equibop/node-modules.nix b/pkgs/by-name/eq/equibop/node-modules.nix
index d095089c7967..4ae1a5fb6218 100644
--- a/pkgs/by-name/eq/equibop/node-modules.nix
+++ b/pkgs/by-name/eq/equibop/node-modules.nix
@@ -50,8 +50,8 @@ stdenvNoCC.mkDerivation {
 
   outputHash =
     {
-      x86_64-linux = "sha256-TKFL47b+Xh8ChlSyXdhRY+zmPAnkHJss2vNblBvOSmw=";
-      aarch64-linux = "sha256-S5JNtQvDLFrOT+XCSMqFltrTlcRAzWcbXbRZk4CEkrA=";
+      x86_64-linux = "sha256-Gtsy22jI9y6a8NB/bRR4j1z1PwFlfJPzIPznr7fLb8M=";
+      aarch64-linux = "sha256-LCmlxa6SZwex33c0zjR+cIIp2HdyHNtpZHoAfFKaR+Y=";
     }
     .${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index f912390eb896..3e58e8822b18 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
-  electron_43,
+  electron_45,
   python3Packages,
   pipewire,
   libpulseaudio,
@@ -18,17 +18,17 @@
   withMiddleClickScroll ? false,
 }:
 let
-  electron = electron_43;
+  electron = electron_45;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "equibop";
-  version = "3.2.2";
+  version = "3.3.4";
 
   src = fetchFromGitHub {
     owner = "Equicord";
     repo = "Equibop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-foKgtyN1jr4+PHwJHTVXrYzWNVYtR1Sq8rLG4VEnujs=";
+    hash = "sha256-wsaVqBYETYFTsG78UInY5Z6VvUr8RLWMC8/eW8lTldY=";
   };
 
   postPatch = ''
@@ -39,10 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/main/updater.ts \
       --replace-fail 'const isOutdated = autoUpdater.checkForUpdates().then(res => Boolean(res?.isUpdateAvailable));' 'const isOutdated = false;'
 
-    # disable auto update for bun
-    substituteInPlace scripts/build/compileArrpc.mts \
-      --replace-fail -baseline ""
-
     # Don't copy arrpc into app.asar
     substituteInPlace package.json \
       --replace-fail '"static",' '"static", "!static/dist/arrpc*",'
@@ -97,8 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     bun run build
 
-    bun run compileArrpc
-
     # can't run it via bunx / npx since fixupPhase was skipped for node_modules
     node node_modules/electron-builder/out/cli/cli.js \
       --dir \
