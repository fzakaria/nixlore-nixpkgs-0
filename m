From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadlock-mod-manager: 0.10.1 -> 0.11.1
Date: Sat, 29 Nov 2025 04:42:59 +0000
Message-ID: <466159.patch.34ddac57bdd8@nixpkgs.nixlore.dev>
In-Reply-To: <466159@nixpkgs.nixlore.dev>
References: <466159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466159/commits/34ddac57bdd846a2f9a34d24d7ba896fcb0c2eb6
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-update-notice.patch               | 20 -------------------
 .../de/deadlock-mod-manager/package.nix       | 10 +++++-----
 2 files changed, 5 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/de/deadlock-mod-manager/disable-update-notice.patch

diff --git a/pkgs/by-name/de/deadlock-mod-manager/disable-update-notice.patch b/pkgs/by-name/de/deadlock-mod-manager/disable-update-notice.patch
deleted file mode 100644
index c1eeed4555eb..000000000000
--- a/pkgs/by-name/de/deadlock-mod-manager/disable-update-notice.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/apps/desktop/src/app.tsx b/apps/desktop/src/app.tsx
-index 70dcbe5ff5..91ac4deb73 100644
---- a/apps/desktop/src/app.tsx
-+++ b/apps/desktop/src/app.tsx
-@@ -68,14 +68,6 @@
-                     <Outlet />
-                   </Layout>
-                   <GlobalPluginRenderer />
--                  <UpdateDialog
--                    downloadProgress={downloadProgress}
--                    isDownloading={isDownloading}
--                    onOpenChange={handleDismiss}
--                    onUpdate={handleUpdate}
--                    open={showUpdateDialog}
--                    update={update}
--                  />
-                   <OnboardingWizard
-                     open={showOnboarding}
-                     onComplete={completeOnboarding}
-
diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 9cd54269c38c..cd48373f60c2 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -26,19 +26,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deadlock-mod-manager";
-  version = "0.10.1";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "deadlock-mod-manager";
     repo = "deadlock-mod-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/84P9ONG25Ia1BnRcbzQuJKt8HwstCzf0bkx1Xc9VgU=";
+    hash = "sha256-0T2/8mfSxfJXWTbLfXaRrrVeBrf0PvpIr41BrnuSwOU=";
   };
 
   cargoRoot = "apps/desktop";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-wVsr6GwCGuuveTDT6oS1keejx+y+oSuE6dGAjvNRrdE=";
+  cargoHash = "sha256-tzF1mFzFCdnB6h43TiVKEKWWQgWlrEm9Xh3HKKnNXZ0=";
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
@@ -76,12 +76,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     fetcherVersion = 2;
     sourceRoot = "source";
-    hash = "sha256-7HhMW28hl2hHi8epcKMTbfuVjKYj+U1N/d2tMcu4aQg=";
+    hash = "sha256-MCzRZt+l2wHETOxzSatPnz5G48HjjGrOj3BVP+S7/Ss=";
   };
 
   patches = [
     ./no-updater-artifacts.patch
-    ./disable-update-notice.patch
   ];
 
   VITE_API_URL = "https://api.deadlockmods.app";
@@ -99,6 +98,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --set WEBKIT_DISABLE_DMABUF_RENDERER 1
       --set DISABLE_UPDATE_DESKTOP_DATABASE 1
       --prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}
+      --add-flags "--disable-auto-update"
     )
   '';
 
