From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/44] alephone-*: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:52 +0000
Message-ID: <565437.patch.5abe0ecf84c3@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/5abe0ecf84c3c947f482b7f7331d35e1418c793d
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alephone/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index 5df2542d7234..d75838e21bf6 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -14,6 +14,7 @@
   libsndfile,
   libvorbis,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
   miniupnpc,
   openal,
@@ -115,31 +116,35 @@ stdenv.mkDerivation (finalAttrs: {
       {
         inherit version;
 
-        desktopItem = makeDesktopItem {
-          name = desktopName;
-          exec = "alephone";
-          genericName = "alephone";
-          categories = [ "Game" ];
-          comment = meta.description;
-          inherit desktopName icon;
-        };
+        desktopItems = [
+          (makeDesktopItem {
+            name = desktopName;
+            exec = "alephone";
+            genericName = "alephone";
+            categories = [ "Game" ];
+            comment = meta.description;
+            inherit desktopName icon;
+          })
+        ];
 
         src = zip;
 
         nativeBuildInputs = [
           makeWrapper
           unzip
+          copyDesktopItems
         ];
 
         dontConfigure = true;
         dontBuild = true;
 
         installPhase = ''
-          mkdir -p $out/bin $out/data/alephone $out/share/applications
+          runHook preInstall
+          mkdir -p $out/bin $out/data/alephone
           cp -a * $out/data/alephone
-          cp $desktopItem/share/applications/* $out/share/applications
           makeWrapper ${finalAttrs.finalPackage}/bin/alephone $out/bin/alephone \
             --add-flags $out/data/alephone
+          runHook postInstall
         '';
       }
       // extraArgs
