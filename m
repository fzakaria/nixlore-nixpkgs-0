From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] techmino: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:33 +0000
Message-ID: <573090.patch.8f18fea91c59@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/8f18fea91c59e5fd70e559a8bf1da67032f8b173
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/techmino/package.nix | 46 +++++++++++++++-------------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/te/techmino/package.nix b/pkgs/by-name/te/techmino/package.nix
index a64d29bdcca7..85cd1cf96f70 100644
--- a/pkgs/by-name/te/techmino/package.nix
+++ b/pkgs/by-name/te/techmino/package.nix
@@ -5,6 +5,7 @@
   callPackage,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   love,
   luajit,
   writeShellScript,
@@ -16,35 +17,39 @@
 let
   pname = "techmino";
   description = "Modern Tetris clone with many features";
-
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = "techmino";
-    icon = fetchurl {
-      name = "techmino.png";
-      url = "https://github.com/26F-Studio/Techmino/assets/9590981/95981af1-f39a-47d9-bd99-a78ab767c08f";
-      hash = "sha256-+j+8m2vwaWgHYSFL6urvTcB0vA+PCZ+FYJ22CNXfcSc=";
-    };
-    comment = description;
-    desktopName = "Techmino";
-    genericName = "Tetris Clone";
-    categories = [ "Game" ];
-  };
 in
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname;
   version = "0.17.21";
 
   src = fetchurl {
-    url = "https://github.com/26F-Studio/Techmino/releases/download/v${version}/Techmino_Bare.love";
+    url = "https://github.com/26F-Studio/Techmino/releases/download/v${finalAttrs.version}/Techmino_Bare.love";
     hash = "sha256-8gMIyNP1FS52LnbpQ+G9XNtK3rQruzkMDRz7Gk9LZcQ=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
 
   dontUnpack = true;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "techmino";
+      icon = fetchurl {
+        name = "techmino.png";
+        url = "https://github.com/26F-Studio/Techmino/assets/9590981/95981af1-f39a-47d9-bd99-a78ab767c08f";
+        hash = "sha256-+j+8m2vwaWgHYSFL6urvTcB0vA+PCZ+FYJ22CNXfcSc=";
+      };
+      comment = description;
+      desktopName = "Techmino";
+      genericName = "Tetris Clone";
+      categories = [ "Game" ];
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
 
@@ -56,9 +61,6 @@ stdenv.mkDerivation rec {
       --add-flags $out/share/games/lovegames/techmino.love \
       --suffix LUA_CPATH : ${ccloader}/lib/lua/${luajit.luaversion}/CCLoader.so
 
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
-
     runHook postInstall
   '';
 
@@ -80,4 +82,4 @@ stdenv.mkDerivation rec {
     mainProgram = "techmino";
     maintainers = with lib.maintainers; [ chayleaf ];
   };
-}
+})
