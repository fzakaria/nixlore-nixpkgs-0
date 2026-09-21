From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/44] discord: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:16 +0000
Message-ID: <565437.patch.892746e2f0e6@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/892746e2f0e66c0891d28ddffdc4defad49a5279
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord/linux.nix | 34 ++++++++++++++++---------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index a205420770b2..d1397687cc4e 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -35,6 +35,7 @@
   addDriverRunpath,
   fetchurl,
   makeDesktopItem,
+  copyDesktopItems,
   autoPatchelfHook,
   cups,
   libdrm,
@@ -164,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeShellWrapper
     brotli
+    copyDesktopItems
   ]
   ++ lib.optionals (!useFHSEnv) [
     autoPatchelfHook
@@ -255,8 +257,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
 
-    ln -s "$desktopItem/share/applications" $out/share/
-
     runHook postInstall
   '';
 
@@ -283,20 +283,22 @@ stdenv.mkDerivation (finalAttrs: {
       echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/opt/${binaryName}/resources/app/injector.js
     '';
 
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = "${binaryName} --url -- %u";
-    icon = pname;
-    inherit desktopName;
-    comment = meta.description;
-    genericName = "Instant Messenger";
-    categories = [
-      "Network"
-      "InstantMessaging"
-    ];
-    mimeTypes = [ "x-scheme-handler/discord" ];
-    startupWMClass = "discord";
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "${binaryName} --url -- %u";
+      icon = pname;
+      inherit desktopName;
+      comment = meta.description;
+      genericName = "Instant Messenger";
+      categories = [
+        "Network"
+        "InstantMessaging"
+      ];
+      mimeTypes = [ "x-scheme-handler/discord" ];
+      startupWMClass = "discord";
+    })
+  ];
 
   passthru = passthru // {
     inherit targetPkgs;
