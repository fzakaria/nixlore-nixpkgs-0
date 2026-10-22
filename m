From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: disable updater
Date: Thu, 22 Oct 2026 11:44:26 +0000
Message-ID: <577324.patch.6a06ca06d736@nixpkgs.nixlore.dev>
In-Reply-To: <577324@nixpkgs.nixlore.dev>
References: <577324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577324/commits/6a06ca06d7361c1ebdec9a0d6372147d06fb25a0
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handy/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index 318c3fd3315e..138b0f9c61d6 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -96,10 +96,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # FoundationModels requires macros that are only shipped with Xcode. The 26.x SDK in Nixpkgs does not have them.
     substituteInPlace src-tauri/build.rs \
       --replace-fail 'has_foundation_models = framework_path.exists()' ' has_foundation_models = false'
-
-    # Disable the in-app updater
-    substituteInPlace src/components/update-checker/UpdateChecker.tsx \
-      --replace-fail 'settings?.update_checks_enabled ?? false' 'false'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace "$cargoDepsCopy"/*/libappindicator-sys-*/src/lib.rs \
@@ -202,6 +198,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gappsWrapperArgs+=(
       --set WEBKIT_DISABLE_DMABUF_RENDERER 1
       --set ALSA_PLUGIN_DIR "${finalAttrs.passthru.alsaPluginDirectory}"
+      # Disable the in-app updater
+      --set HANDY_DISABLE_UPDATER 1
     )
   '';
 
