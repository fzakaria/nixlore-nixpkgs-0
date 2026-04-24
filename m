From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-derivation: use attrset lookup for configurePlatforms flags
Date: Fri, 24 Apr 2026 17:32:43 +0000
Message-ID: <513126.patch.59594ca930a5@nixpkgs.nixlore.dev>
In-Reply-To: <513126@nixpkgs.nixlore.dev>
References: <513126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513126/commits/59594ca930a55e5965e54713e291ac122af0ce56
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace three separate platform flag bindings and the
elem+optional+++ chain with a single configurePlatformFlagMap attrset
and map-based lookup. This is simpler, respects user-specified
configurePlatforms order, fails fast on invalid platform names instead
of silently dropping them, and is trivially extensible.

The fast path (configurePlatforms == defaultConfigurePlatforms, which
covers the vast majority of derivations) still returns the pre-computed
defaultConfigurePlatformsFlags and is unaffected.
---
 pkgs/stdenv/generic/make-derivation.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 4406bef8f908..334bceacb18c 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -219,13 +219,12 @@ let
     "build"
     "host"
   ];
-  buildPlatformConfigureFlag = "--build=${buildPlatform.config}";
-  hostPlatformConfigureFlag = "--host=${hostPlatform.config}";
-  targetPlatformConfigureFlag = "--target=${targetPlatform.config}";
-  defaultConfigurePlatformsFlags = optionals useDefaultConfigurePlatforms [
-    buildPlatformConfigureFlag
-    hostPlatformConfigureFlag
-  ];
+  configurePlatformFlagMap = {
+    build = "--build=${buildPlatform.config}";
+    host = "--host=${hostPlatform.config}";
+    target = "--target=${targetPlatform.config}";
+  };
+  defaultConfigurePlatformsFlags = map (p: configurePlatformFlagMap.${p}) defaultConfigurePlatforms;
 
   # TODO(@Ericson2314): Make always true and remove / resolve #178468
   defaultStrictDeps = if config.strictDepsByDefault then true else hostPlatform != buildPlatform;
@@ -607,9 +606,7 @@ let
               if configurePlatforms == defaultConfigurePlatforms then
                 defaultConfigurePlatformsFlags
               else
-                optional (elem "build" configurePlatforms) buildPlatformConfigureFlag
-                ++ optional (elem "host" configurePlatforms) hostPlatformConfigureFlag
-                ++ optional (elem "target" configurePlatforms) targetPlatformConfigureFlag
+                map (p: configurePlatformFlagMap.${p}) configurePlatforms
             );
 
           inherit patches;
