From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] bonfire: remove no longer needed `yarnConfigHook`
Date: Fri, 07 Aug 2026 02:46:04 +0000
Message-ID: <550073.patch.3c56d16f00ad@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/3c56d16f00ad88d3d926cd088a13833ab562f4ae
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix | 62 +++++++++++++++--------------
 1 file changed, 33 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index 93e6fce63424..ef9b4d3a033b 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -19,7 +19,6 @@
   stdenv,
   writeShellApplication,
   yarn-berry_4,
-  yarnConfigHook,
 
   FLAVOUR,
   ...
@@ -259,7 +258,7 @@ beamPkgs.mixRelease (
 
               package = finalAttrs.passthru.yarn-berry.fetchYarnBerryDeps {
                 name = "${pname}-yarn-deps";
-                yarnLock = "${finalAttrs.mixNixDeps.${pname}}"+"/src/assets/yarn.lock";
+                yarnLock = "${finalAttrs.mixNixDeps.${pname}}" + "/src/assets/yarn.lock";
                 hash = lib.readFile (
                   extensions/. + "/${finalAttrs.env.FLAVOUR}/deps/${pname}/yarnBerryOfflineCache.hash"
                 );
@@ -833,30 +832,34 @@ beamPkgs.mixRelease (
         # Description: bundles yarn-berry assets of dependencies, including build.ext bundles.
         # Note that /src is used instead of .src to be sure to have any patch applied,
         # to replace `deps/${dep}/` which must be… writable.
-        (let yarn-berry-offline = finalAttrs.passthru.yarn-berry.overrideAttrs (old: {
-               pname = old.pname + "-offline";
-               patches = (old.patches or [ ]) ++ finalAttrs.passthru.yarn-berry.berryOfflinePatches;
-             }); in
-        lib.concatMapStringsSep "\n" (dep: ''
-          rm -rf deps/${dep}
-          cp --no-preserve=mode -r \
-            ${finalAttrs.mixNixDeps.${dep}}/src \
-            deps/${dep}
-          pushd deps/${dep}/assets
-          yarnOfflineCache="${finalAttrs.passthru.yarnBerryOfflineCaches.${dep}.package}" \
-          missingHashes="${finalAttrs.passthru.yarnBerryOfflineCaches.${dep}.package.missingHashes}" \
-          PATH="${lib.makeBinPath [ finalAttrs.passthru.yarn-berry.yarn-berry-offline ]}:$PATH" \
-          yarnBerryConfigHook
-
-          echo >&2 dep=${dep}
-          if grep -q build.ext package.json; then
+        (
+          let
+            yarn-berry-offline = finalAttrs.passthru.yarn-berry.overrideAttrs (old: {
+              pname = old.pname + "-offline";
+              patches = (old.patches or [ ]) ++ finalAttrs.passthru.yarn-berry.berryOfflinePatches;
+            });
+          in
+          lib.concatMapStringsSep "\n" (dep: ''
+            rm -rf deps/${dep}
+            cp --no-preserve=mode -r \
+              ${finalAttrs.mixNixDeps.${dep}}/src \
+              deps/${dep}
+            pushd deps/${dep}/assets
+            yarnOfflineCache="${finalAttrs.passthru.yarnBerryOfflineCaches.${dep}.package}" \
+            missingHashes="${finalAttrs.passthru.yarnBerryOfflineCaches.${dep}.package.missingHashes}" \
             PATH="${lib.makeBinPath [ finalAttrs.passthru.yarn-berry.yarn-berry-offline ]}:$PATH" \
-            YARN_IGNORE_PATH=1 \
-            ${lib.getExe' yarn-berry-offline "yarn"} build.ext
-          fi
-          popd
-        '') (lib.attrNames finalAttrs.passthru.yarnBerryOfflineCaches))
-        
+            yarnBerryConfigHook
+
+            echo >&2 dep=${dep}
+            if grep -q build.ext package.json; then
+              PATH="${lib.makeBinPath [ finalAttrs.passthru.yarn-berry.yarn-berry-offline ]}:$PATH" \
+              YARN_IGNORE_PATH=1 \
+              ${lib.getExe' yarn-berry-offline "yarn"} build.ext
+            fi
+            popd
+          '') (lib.attrNames finalAttrs.passthru.yarnBerryOfflineCaches)
+        )
+
         # See: justfile#prepare-flavour-theme ${finalAttrs.env.FLAVOUR}
         ''
           sh -x ./prepare-flavour-theme.sh ${finalAttrs.env.FLAVOUR}
@@ -890,10 +893,11 @@ beamPkgs.mixRelease (
         ''
           substituteInPlace assets/package.json \
             --replace-fail "NODE_PATH=./node_modules:./js" \
-                           "NODE_PATH=${lib.concatMapStrings
-                                         (n: "../../${n}/assets/node_modules:")
-                                         (lib.attrNames finalAttrs.passthru.yarnBerryOfflineCaches)
-                                       }./node_modules:./js"
+                           "NODE_PATH=${
+                             lib.concatMapStrings (n: "../../${n}/assets/node_modules:") (
+                               lib.attrNames finalAttrs.passthru.yarnBerryOfflineCaches
+                             )
+                           }./node_modules:./js"
         ''
         # See: justfile#_rel-compile-assets
         ''
