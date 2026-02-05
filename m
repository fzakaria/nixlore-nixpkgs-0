From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: Get rid of overcomplicated `overrride` dance in `default.nix`
Date: Thu, 05 Feb 2026 19:57:34 +0000
Message-ID: <487404.patch.75a2aca1ddee@nixpkgs.nixlore.dev>
In-Reply-To: <487404@nixpkgs.nixlore.dev>
References: <487404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487404/commits/75a2aca1ddee1f7500e161de9066bb29bb250d50
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new logic is much easier to read, and (I hope!) better documented.

As an added bonus, replace with the `with src` with a more targeted `let
inherit`.

(cherry picked from commit ccf48cf16b4595e90e893019317c7bed78804fe7)
---
 pkgs/applications/emulators/wine/default.nix  | 19 +++-----------
 pkgs/applications/emulators/wine/packages.nix | 26 +++++++++++++++++--
 2 files changed, 27 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 55a4172b402a..1d34ce36b5b1 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -49,10 +49,10 @@
 
 let
   wine-build =
-    build: release:
+    build:
     lib.getAttr build (
       callPackage ./packages.nix {
-        wineRelease = release;
+        inherit wineRelease;
         supportFlags = {
           inherit
             alsaSupport
@@ -91,18 +91,5 @@ let
         inherit moltenvk;
       }
     );
-
-  baseRelease =
-    {
-      staging = "unstable";
-      yabridge = "yabridge";
-    }
-    .${wineRelease} or null;
 in
-if baseRelease != null then
-  (wine-build wineBuild baseRelease).override {
-    inherit wineRelease;
-    useStaging = true;
-  }
-else
-  wine-build wineBuild wineRelease
+wine-build wineBuild
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index b5d6942ae914..6070c68b64c2 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -18,9 +18,27 @@
 }:
 
 let
-  src = lib.getAttr wineRelease (callPackage ./sources.nix { });
+  sources = callPackage ./sources.nix { };
+
+  # "staging" of course enables staging, but for "yabridge" we do too
+  # --- we are not interested in yabridge without the staging patches
+  # applied.
+  useStaging = wineRelease == "staging" || wineRelease == "yabridge";
+
+  # Map wineRelease to actual source. Many versions have a "staging"
+  # variant, but when we say "staging", the version we want to use is
+  # "unstable".
+  baseRelease = if wineRelease == "staging" then "unstable" else wineRelease;
+
+  src = lib.getAttr baseRelease (callPackage ./sources.nix { });
+  inherit (src)
+    version
+    patches
+    gecko32
+    gecko64
+    mono
+    ;
 in
-with src;
 {
   wine32 = pkgsi686Linux.callPackage ./base.nix {
     pname = "wine";
@@ -31,6 +49,7 @@ with src;
       patches
       moltenvk
       wineRelease
+      useStaging
       # Forcing these `nativeBuildInputs` used in the `staging` to come
       # from ambient `pkgs`, rather than being provided by
       # `pkgsi686Linux.callPackage` for that platform.
@@ -58,6 +77,7 @@ with src;
       patches
       moltenvk
       wineRelease
+      useStaging
       ;
     pkgArches = [ pkgs ];
     mingwGccs = with pkgsCross; [ mingwW64.buildPackages.gcc ];
@@ -79,6 +99,7 @@ with src;
       patches
       moltenvk
       wineRelease
+      useStaging
       ;
     stdenv = stdenv_32bit;
     pkgArches = [
@@ -112,6 +133,7 @@ with src;
       patches
       moltenvk
       wineRelease
+      useStaging
       ;
     supportFlags = supportFlags // {
       mingwSupport = true;
