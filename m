From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flutter: remove with lib
Date: Wed, 13 Aug 2025 08:33:02 +0000
Message-ID: <433311.patch.086140219e4f@nixpkgs.nixlore.dev>
In-Reply-To: <433311@nixpkgs.nixlore.dev>
References: <433311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433311/commits/086140219e4f413e7d4bc92143ea91f4cdc53c47
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/engine/package.nix      | 32 +++++++++----------
 .../development/compilers/flutter/flutter.nix | 14 ++++----
 2 files changed, 22 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index 76300ee2b5ed..343a9957ea61 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -347,21 +347,19 @@ stdenv.mkDerivation (finalAttrs: {
     dart = callPackage ./dart.nix { engine = finalAttrs.finalPackage; };
   };
 
-  meta =
-    with lib;
-    {
-      # Very broken on Darwin
-      broken = stdenv.hostPlatform.isDarwin;
-      description = "Flutter engine";
-      homepage = "https://flutter.dev";
-      maintainers = with maintainers; [ RossComputerGuy ];
-      license = licenses.bsd3;
-      platforms = [
-        "x86_64-linux"
-        "aarch64-linux"
-        "x86_64-darwin"
-        "aarch64-darwin"
-      ];
-    }
-    // lib.optionalAttrs (lib.versionOlder flutterVersion "3.22") { hydraPlatforms = [ ]; };
+  meta = {
+    # Very broken on Darwin
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Flutter engine";
+    homepage = "https://flutter.dev";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = lib.licenses.bsd3;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  }
+  // lib.optionalAttrs (lib.versionOlder flutterVersion "3.22") { hydraPlatforms = [ ]; };
 })
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index e1aed72276e1..fb7b3fa4a9cc 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -189,14 +189,14 @@ let
       inherit engine;
     };
 
-    meta = with lib; {
-      description = "Flutter is Google's SDK for building mobile, web and desktop with Dart";
+    meta = {
+      description = "Makes it easy and fast to build beautiful apps for mobile and beyond";
       longDescription = ''
-        Flutter is Google’s UI toolkit for building beautiful,
-        natively compiled applications for mobile, web, and desktop from a single codebase.
+        Flutter is Google's SDK for crafting beautiful,
+        fast user experiences for mobile, web, and desktop from a single codebase.
       '';
       homepage = "https://flutter.dev";
-      license = licenses.bsd3;
+      license = lib.licenses.bsd3;
       platforms = [
         "x86_64-linux"
         "aarch64-linux"
@@ -204,10 +204,10 @@ let
         "aarch64-darwin"
       ];
       mainProgram = "flutter";
-      maintainers = with maintainers; [
+      maintainers = with lib.maintainers; [
         ericdallo
       ];
-      teams = [ teams.flutter ];
+      teams = [ lib.teams.flutter ];
     };
   };
 in
