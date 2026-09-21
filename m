From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/44] rxvt-unicode-unwrapped: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:39 +0000
Message-ID: <565437.patch.07821c7df829@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/07821c7df829424887d8c9007c318f16c15a36a2
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rx/rxvt-unicode-unwrapped/package.nix     | 35 +++++++++++--------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
index c324140ab2ed..8c0807777fed 100644
--- a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
+++ b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   makeDesktopItem,
+  copyDesktopItems,
   libx11,
   libxt,
   libxft,
@@ -28,19 +29,6 @@ let
   version = "9.31";
   description = "Clone of the well-known terminal emulator rxvt";
 
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = "urxvt";
-    icon = "utilities-terminal";
-    comment = description;
-    desktopName = "URxvt";
-    genericName = pname;
-    categories = [
-      "System"
-      "TerminalEmulator"
-    ];
-  };
-
   fetchPatchFromAUR =
     {
       package,
@@ -64,7 +52,10 @@ stdenv.mkDerivation {
     sha256 = "qqE/y8FJ/g8/OR+TMnlYD3Spb9MS1u0GuP8DwtRmcug=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
   buildInputs = [
     libx11
     libxt
@@ -81,6 +72,21 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional gdkPixbufSupport gdk-pixbuf;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "urxvt";
+      icon = "utilities-terminal";
+      comment = description;
+      desktopName = "URxvt";
+      genericName = pname;
+      categories = [
+        "System"
+        "TerminalEmulator"
+      ];
+    })
+  ];
+
   outputs = [
     "out"
     "terminfo"
@@ -160,7 +166,6 @@ stdenv.mkDerivation {
   postInstall = ''
     mkdir -p $out/nix-support
     echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
-    cp -r ${desktopItem}/share/applications/ $out/share/
   '';
 
   passthru.tests.test = nixosTests.terminal-emulators.urxvt;
