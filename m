From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yarn-berry_{3,4}-fetcher: Fix cross
Date: Mon, 01 Dec 2025 01:17:16 +0000
Message-ID: <466700.patch.28bc78080b2b@nixpkgs.nixlore.dev>
In-Reply-To: <466700@nixpkgs.nixlore.dev>
References: <466700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466700/commits/28bc78080b2bfecf13a088d62bd0646ee8281e19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yarn-berry_4-fetcher = yarn-berry_4.yarn-berry-fetcher;` gives
infinite recursion

(cherry picked from commit 388709dd5984f7a65391821086d875704661a910)
---
 .../by-name/ya/yarn-berry/fetcher/default.nix | 57 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  6 ++
 2 files changed, 37 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/default.nix b/pkgs/by-name/ya/yarn-berry/fetcher/default.nix
index 00925e28b195..312a88aee83d 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/default.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/default.nix
@@ -1,12 +1,13 @@
 {
   lib,
-  newScope,
   yarn-berry,
   yarn,
   replaceVars,
   libzip,
   zlib,
   zlib-ng,
+  makeScopeWithSplicing',
+  generateSplicesForMkScope,
 }:
 
 let
@@ -56,32 +57,36 @@ let
           });
     };
   };
-in
 
-lib.makeScope newScope (
-  final:
-  let
-    berryVersion = lib.versions.major yarn-berry.version;
+  berryVersion = lib.versions.major yarn-berry.version;
+
+  otherSplices = generateSplicesForMkScope "yarn-berry_${berryVersion}-fetcher";
+in
 
-    err = throw ''
-      Berry version ${toString berryVersion} not supported by yarn-berry-fetcher.
-      Supported versions: ${lib.concatStringsSep ", " (lib.attrNames variantOverlays)}
-    '';
-    variantOverlay = (variantOverlays.${berryVersion} or err) final;
-  in
-  (
-    {
-      inherit yarn-berry berryVersion;
+makeScopeWithSplicing' {
+  inherit otherSplices;
+  f =
+    final:
+    let
+      err = throw ''
+        Berry version ${toString berryVersion} not supported by yarn-berry-fetcher.
+        Supported versions: ${lib.concatStringsSep ", " (lib.attrNames variantOverlays)}
+      '';
+      variantOverlay = (variantOverlays.${berryVersion} or err) final;
+    in
+    (
+      {
+        inherit yarn-berry berryVersion;
 
-      yarn-berry-offline = final.yarn-berry.overrideAttrs (old: {
-        pname = old.pname + "-offline";
-        patches = (old.patches or [ ]) ++ final.berryOfflinePatches;
-      });
+        yarn-berry-offline = final.yarn-berry.overrideAttrs (old: {
+          pname = old.pname + "-offline";
+          patches = (old.patches or [ ]) ++ final.berryOfflinePatches;
+        });
 
-      yarn-berry-fetcher = final.callPackage ./yarn-berry-fetcher.nix { };
-      fetchYarnBerryDeps = final.callPackage ./fetch-yarn-berry-deps.nix { };
-      yarnBerryConfigHook = final.callPackage ./yarn-berry-config-hook.nix { };
-    }
-    // variantOverlay
-  )
-)
+        yarn-berry-fetcher = final.callPackage ./yarn-berry-fetcher.nix { };
+        fetchYarnBerryDeps = final.callPackage ./fetch-yarn-berry-deps.nix { };
+        yarnBerryConfigHook = final.callPackage ./yarn-berry-config-hook.nix { };
+      }
+      // variantOverlay
+    );
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58a748172410..a9b36534b3f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4190,7 +4190,13 @@ with pkgs;
   yapf = with python3Packages; toPythonApplication yapf;
 
   yarn-berry_4 = yarn-berry.override { berryVersion = 4; };
+  yarn-berry_4-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
+    yarn-berry = yarn-berry_4;
+  };
   yarn-berry_3 = yarn-berry.override { berryVersion = 3; };
+  yarn-berry_3-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
+    yarn-berry = yarn-berry_3;
+  };
 
   yarn2nix-moretea = callPackage ../development/tools/yarn2nix-moretea { };
 
