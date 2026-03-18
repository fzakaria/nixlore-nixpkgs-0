From: "Majitelll" <jonnyxeko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _010editor: 16.0.3 -> 16.0.4
Date: Wed, 18 Mar 2026 14:14:23 +0000
Message-ID: <501032.patch.429c3474d700@nixpkgs.nixlore.dev>
In-Reply-To: <501032@nixpkgs.nixlore.dev>
References: <501032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501032/commits/429c3474d7000af85e5df7673521537008afb152
X-GitHub-Login: Majitelll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_0/_010editor/package.nix | 54 ++++++++++++--------------
 1 file changed, 25 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
index 342a8ad3e905..ec4b21efa289 100644
--- a/pkgs/by-name/_0/_010editor/package.nix
+++ b/pkgs/by-name/_0/_010editor/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   fetchurl,
   autoPatchelfHook,
+  copyDesktopItems,
   makeWrapper,
   makeDesktopItem,
   cups,
@@ -14,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "010editor";
-  version = "16.0.3";
+  version = "16.0.4";
 
   src = finalAttrs.passthru.srcs.${stdenv.hostPlatform.system};
 
@@ -27,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       autoPatchelfHook
+      copyDesktopItems
       makeWrapper
       qt6.wrapQtAppsHook
     ]
@@ -54,54 +56,48 @@ stdenv.mkDerivation (finalAttrs: {
           --unset QT_PLUGIN_PATH \
           --set XKB_CONFIG_ROOT ${xkeyboard-config}/share/X11/xkb
 
-        # Install icon + desktop entry
+        # Install icon
         install -D $out/opt/010_icon_128x128.png $out/share/icons/hicolor/128x128/apps/010.png
-        install -D $desktopItem/share/applications/* -t $out/share/applications/
       '';
     in
     ''
       runHook preInstall
-      ${
-        if stdenv.hostPlatform.isDarwin then
-          darwinInstall
-        else if stdenv.hostPlatform.isLinux then
-          linuxInstall
-        else
-          "echo 'Unsupported Platform' && exit 1"
-      }
+      ${if stdenv.hostPlatform.isDarwin then darwinInstall else linuxInstall}
       runHook postInstall
     '';
 
-  desktopItem = makeDesktopItem {
-    name = "010editor";
-    exec = "010editor %f";
-    icon = "010";
-    desktopName = "010 Editor";
-    genericName = "Text and hex editor";
-    categories = [ "Development" ];
-    mimeTypes = [
-      "text/html"
-      "text/plain"
-      "text/x-c++hdr"
-      "text/x-c++src"
-      "text/xml"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "010editor";
+      exec = "010editor %f";
+      icon = "010";
+      desktopName = "010 Editor";
+      genericName = "Text and hex editor";
+      categories = [ "Development" ];
+      mimeTypes = [
+        "text/html"
+        "text/plain"
+        "text/x-c++hdr"
+        "text/x-c++src"
+        "text/xml"
+      ];
+    })
+  ];
 
   passthru.srcs = {
     x86_64-linux = fetchzip {
       url = "https://download.sweetscape.com/010EditorLinux64Installer${finalAttrs.version}.tar.gz";
-      hash = "sha256-4p7EZ/wcOgcLKTAGgTlJVvabeIttI0UFl+DF7V7ma50=";
+      hash = "sha256-M1D2Bmi45sYiB0Ci+0X0AxyIeR+On60xt4jP1Jsy5tA=";
     };
 
     x86_64-darwin = fetchurl {
       url = "https://download.sweetscape.com/010EditorMac64Installer${finalAttrs.version}.dmg";
-      hash = "sha256-v1QdX+osklCXtg0HoT3+HnEL+AbVhynJ0XA+jA7bX3M=";
+      hash = "sha256-vsI0VgcJGleJTQ5C1JaiCkELfWfwgFhyCx+6j5mldIk=";
     };
 
     aarch64-darwin = fetchurl {
       url = "https://download.sweetscape.com/010EditorMacARM64Installer${finalAttrs.version}.dmg";
-      hash = "sha256-CmatQUVGJHpi23b5C3betL6YkP3+gOA9p+xfUbsKxi0=";
+      hash = "sha256-+yU5JdPNS2BfiZLsBLyyC+ieVNqbIWba3teBlTIDWtk=";
     };
   };
 
