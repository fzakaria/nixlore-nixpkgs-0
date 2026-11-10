From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratspeak: allow building without rsLXST support
Date: Tue, 10 Nov 2026 22:52:30 +0000
Message-ID: <586444.patch.db7be3992297@nixpkgs.nixlore.dev>
In-Reply-To: <586444@nixpkgs.nixlore.dev>
References: <586444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586444/commits/db7be39922975e9deb832c5b2ba44f0198cce3cb
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratspeak/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
index 945adcf3dd9b..6a8de85fd604 100644
--- a/pkgs/by-name/ra/ratspeak/package.nix
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -17,6 +17,8 @@
   webkitgtk_4_1,
   wrapGAppsHook4,
   sqlite,
+  # rsLXST is an optional, experimental dependency
+  withExperimentalVoice ? true,
 }:
 
 let
@@ -62,6 +64,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   # The app expects the protocol repos next to its own checkout.
+  # rsLXST must be in tree even when it's disabled for the build. See:
+  # https://docs.ratspeak.org/docs/reference/building-from-source#common-build-problems
   postUnpack = ''
     cp -r ${rsReticulum} rsReticulum
     cp -r ${rsLXMF} rsLXMF
@@ -73,6 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-VXduGeMzGvuMLUa/tFk0N+zmbDqh8cwZGs5IAYGHxLQ=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
+  buildNoDefaultFeatures = !withExperimentalVoice;
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -117,16 +122,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license =
       with lib.licenses;
       # https://github.com/ratspeak/Ratspeak/blob/v1.0.43/NOTICE
-      AND [
-        # Ratspeak, rsReticulum, rsLXMF
-        reticulum
-        # lrgp-rs
-        mit
+      AND (
+        [
+          # Ratspeak, rsReticulum, rsLXMF
+          reticulum
+          # lrgp-rs
+          mit
+        ]
         # rsLXST is distributed under a non-free license that only allows
         # unmodified, non-commercial use with Ratspeak.
         # https://github.com/ratspeak/rsLXST/blob/ratspeak-v1.0.43/LICENSE
-        unfreeRedistributable
-      ];
+        ++ lib.optional withExperimentalVoice unfreeRedistributable
+      );
     maintainers = with lib.maintainers; [ eldios ];
     platforms = lib.platforms.linux;
     mainProgram = "ratspeak";
