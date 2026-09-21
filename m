From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/44] scenic-view: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 21 Sep 2026 07:20:44 +0000
Message-ID: <565437.patch.bff0fb36408e@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/bff0fb36408e5cc0a8672bfc56c723806c3c170f
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenic-view/package.nix | 49 ++++++++++++-------------
 1 file changed, 24 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/sc/scenic-view/package.nix b/pkgs/by-name/sc/scenic-view/package.nix
index ff33518da51a..4055d26fefd6 100644
--- a/pkgs/by-name/sc/scenic-view/package.nix
+++ b/pkgs/by-name/sc/scenic-view/package.nix
@@ -7,6 +7,7 @@
   gradle_8,
   fetchpatch2,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
 }:
 let
@@ -17,36 +18,20 @@ let
     }
   );
 
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "scenic-view";
   version = "11.0.2";
 
   src = fetchFromGitHub {
     owner = "JonathanGiles";
     repo = "scenic-view";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "1idfh9hxqs4fchr6gvhblhvjqk4mpl4rnpi84vn1l3yb700z7dwy";
   };
 
-  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
-  gradle = gradle_8;
-
-  desktopItem = makeDesktopItem {
-    name = "scenic-view";
-    desktopName = "scenic-view";
-    exec = "scenic-view";
-    comment = "JavaFx application to visualize and modify the scenegraph of running JavaFx applications.";
-    mimeTypes = [
-      "application/java"
-      "application/java-vm"
-      "application/java-archive"
-    ];
-    categories = [ "Development" ];
-  };
-
-in
-stdenv.mkDerivation rec {
-  inherit pname version src;
-
   patches = [
     (fetchpatch2 {
       url = "https://github.com/JonathanGiles/scenic-view/commit/0f682bba77e9662ce860216987c94e468f5da421.patch?full_index=1";
@@ -60,10 +45,26 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     gradle
     makeWrapper
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "scenic-view";
+      desktopName = "scenic-view";
+      exec = "scenic-view";
+      comment = "JavaFx application to visualize and modify the scenegraph of running JavaFx applications.";
+      mimeTypes = [
+        "application/java"
+        "application/java-vm"
+        "application/java-archive"
+      ];
+      categories = [ "Development" ];
+    })
   ];
 
   mitmCache = gradle.fetchDeps {
-    inherit pname;
+    inherit (finalAttrs) pname;
     data = ./deps.json;
   };
 
@@ -81,8 +82,6 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  desktopItems = [ desktopItem ];
-
   meta = {
     broken =
       stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
@@ -102,4 +101,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ wirew0rm ];
     platforms = lib.platforms.all;
   };
-}
+})
