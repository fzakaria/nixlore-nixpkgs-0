From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/44] tome2: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:48 +0000
Message-ID: <565437.patch.857969f4f39e@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/857969f4f39eb5086643c7acbbb17fda69123bbb
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tome2/package.nix | 40 +++++++++++++++----------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/to/tome2/package.nix b/pkgs/by-name/to/tome2/package.nix
index 4b2ce79a258b..aba715f5a481 100644
--- a/pkgs/by-name/to/tome2/package.nix
+++ b/pkgs/by-name/to/tome2/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeDesktopItem,
+  copyDesktopItems,
   ncurses,
   libx11,
   boost,
@@ -12,21 +13,6 @@
 let
   pname = "tome2";
   description = "Dungeon crawler similar to Angband, based on the works of Tolkien";
-
-  desktopItem = makeDesktopItem {
-    desktopName = pname;
-    name = pname;
-    exec = "${pname}-x11";
-    icon = pname;
-    comment = description;
-    type = "Application";
-    categories = [
-      "Game"
-      "RolePlaying"
-    ];
-    genericName = pname;
-  };
-
 in
 stdenv.mkDerivation {
   inherit pname;
@@ -45,16 +31,30 @@ stdenv.mkDerivation {
     boost
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+  ];
 
   cmakeFlags = [
     "-DSYSTEM_INSTALL=ON"
   ];
 
-  postInstall = ''
-    mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/*.desktop $out/share/applications
-  '';
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = pname;
+      name = pname;
+      exec = "${pname}-x11";
+      icon = pname;
+      comment = description;
+      type = "Application";
+      categories = [
+        "Game"
+        "RolePlaying"
+      ];
+      genericName = pname;
+    })
+  ];
 
   meta = {
     inherit description;
