From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gomuks-desktop: add support for aarch64-darwin
Date: Tue, 27 Oct 2026 20:15:55 +0000
Message-ID: <579776.patch.01367f56965c@nixpkgs.nixlore.dev>
In-Reply-To: <579776@nixpkgs.nixlore.dev>
References: <579776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579776/commits/01367f56965c104e8cfedc15dbb1cb2c84e48904
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44bd81ebcad95985348be0488a4a2672020070ed)
---
 .../electron-forge-disable-signing.patch      | 25 ++++++++++++++
 pkgs/by-name/go/gomuks-desktop/package.nix    | 33 ++++++++++++++++---
 2 files changed, 53 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/go/gomuks-desktop/electron-forge-disable-signing.patch

diff --git a/pkgs/by-name/go/gomuks-desktop/electron-forge-disable-signing.patch b/pkgs/by-name/go/gomuks-desktop/electron-forge-disable-signing.patch
new file mode 100644
index 000000000000..88e2cebd39fb
--- /dev/null
+++ b/pkgs/by-name/go/gomuks-desktop/electron-forge-disable-signing.patch
@@ -0,0 +1,25 @@
+diff --git a/forge.config.ts b/forge.config.ts
+index d7271ed0..9ff769a9 100644
+--- a/forge.config.ts
++++ b/forge.config.ts
+@@ -53,12 +53,6 @@ const config: ForgeConfig = {
+ 		],
+ 		appVersion,
+ 		icon: "icon",
+-		osxSign: {},
+-		osxNotarize: process.env.APPLE_API_KEY_PATH ? {
+-			appleApiKey: process.env.APPLE_API_KEY_PATH,
+-			appleApiKeyId: process.env.APPLE_API_KEY_ID!,
+-			appleApiIssuer: process.env.APPLE_API_ISSUER!,
+-		} : undefined,
+ 		appBundleId: "app.gomuks.desktop",
+ 		appCategoryType: "public.app-category.social-networking",
+ 		extraResource: ["tray@2x.png", "trayTemplate@2x.png", "icon.png"],
+@@ -153,6 +147,7 @@ const config: ForgeConfig = {
+ 		}),
+ 		new FusesPlugin({
+ 			version: FuseVersion.V1,
++			resetAdHocDarwinSignature: false,
+ 			[FuseV1Options.RunAsNode]: false,
+ 			[FuseV1Options.EnableCookieEncryption]: true,
+ 			[FuseV1Options.EnableNodeOptionsEnvironmentVariable]: false,
diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
index fdb353dc76dc..758811da585f 100644
--- a/pkgs/by-name/go/gomuks-desktop/package.nix
+++ b/pkgs/by-name/go/gomuks-desktop/package.nix
@@ -5,14 +5,15 @@
   makeDesktopItem,
   copyDesktopItems,
 
-  electron_42,
+  electron_44,
   zip,
   makeWrapper,
+  darwin,
 
   gomuks-web,
 }:
 let
-  electron = electron_42;
+  electron = electron_44;
 in
 buildNpmPackage (finalAttrs: {
   pname = "gomuks-desktop";
@@ -30,12 +31,18 @@ buildNpmPackage (finalAttrs: {
   patches = [
     # allow specifying location of icons and gomuks-web binary at runtime
     ./resources-path.patch
+
+    # prevent electron forge from signing the app itself
+    ./electron-forge-disable-signing.patch
   ];
 
   nativeBuildInputs = [
     zip
     makeWrapper
     copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
   ];
 
   env = {
@@ -62,7 +69,8 @@ buildNpmPackage (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mkdir -p $out/share/gomuks-desktop
     cp -r out/gomuks-desktop-*/resources $out/share/gomuks-desktop
 
@@ -78,6 +86,22 @@ buildNpmPackage (finalAttrs: {
 
     runHook copyDesktopItems
     runHook postInstall
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    mkdir -p $out/Applications
+
+    cp -r out/gomuks-desktop-*/gomuks-desktop.app $out/Applications/
+    mv $out/Applications/{gomuks-desktop,Gomuks}.app
+
+    mv $out/Applications/Gomuks.app/Contents/MacOS/gomuks-desktop \
+      $out/Applications/Gomuks.app/Contents/MacOS/gomuks-desktop-bin
+    makeWrapper $out/Applications/Gomuks.app/Contents/MacOS/gomuks-desktop-bin \
+      $out/Applications/Gomuks.app/Contents/MacOS/gomuks-desktop \
+      --set-default GOMUKS_DESKTOP_BINARY_PATH ${gomuks-web}/bin/gomuks-web \
+      --set-default GOMUKS_DESKTOP_RESOURCES_PATH $out/Applications/Gomuks.app/Contents/Resources/ \
+      --inherit-argv0
+
+    runHook postInstall
   '';
 
   desktopItems = [
@@ -108,7 +132,6 @@ buildNpmPackage (finalAttrs: {
       logn
       xaltsc
     ];
-    platforms = with lib.platforms; linux ++ darwin ++ windows;
-    broken = stdenv.hostPlatform.isDarwin;
+    platforms = electron.meta.platforms;
   };
 })
