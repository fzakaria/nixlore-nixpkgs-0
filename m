From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] bonfire: include `build.ext` bundles
Date: Fri, 07 Aug 2026 02:46:00 +0000
Message-ID: <550073.patch.81b9b405c464@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/81b9b405c46475bfd6bbbd3a3923af7338d7d6ee
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index 97dd93199154..0f76f25b75fd 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -824,13 +824,18 @@ beamPkgs.mixRelease (
       # in there because `deps.nix` will be updated by then.
       preBuild = lib.concatStringsSep "\n" [
         ''
+          set -x
           mkdir -p deps
         ''
 
-        # Explanation: same but for yarn-berry assets.
+        # Description: bundles yarn-berry assets of dependencies, including build.ext bundles.
         # Note that /src is used instead of .src to be sure to have any patch applied,
         # to replace `deps/${dep}/` which must be… writable.
-        (lib.concatMapStringsSep "\n" (dep: ''
+        (let yarn-berry-offline = finalAttrs.passthru.yarn-berry.overrideAttrs (old: {
+               pname = old.pname + "-offline";
+               patches = (old.patches or [ ]) ++ finalAttrs.passthru.yarn-berry.berryOfflinePatches;
+             }); in
+        lib.concatMapStringsSep "\n" (dep: ''
           rm -rf deps/${dep}
           cp --no-preserve=mode -r \
             ${finalAttrs.mixNixDeps.${dep}}/src \
@@ -840,9 +845,16 @@ beamPkgs.mixRelease (
           missingHashes="${finalAttrs.passthru.yarnBerryOfflineCaches.${dep}.package.missingHashes}" \
           PATH="${lib.makeBinPath [ finalAttrs.passthru.yarn-berry.yarn-berry-offline ]}:$PATH" \
           yarnBerryConfigHook
+
+          echo >&2 dep=${dep}
+          if grep -q build.ext package.json; then
+            PATH="${lib.makeBinPath [ finalAttrs.passthru.yarn-berry.yarn-berry-offline ]}:$PATH" \
+            YARN_IGNORE_PATH=1 \
+            ${lib.getExe' yarn-berry-offline "yarn"} build.ext
+          fi
           popd
         '') (lib.attrNames finalAttrs.passthru.yarnBerryOfflineCaches))
-
+        
         # See: justfile#prepare-flavour-theme ${finalAttrs.env.FLAVOUR}
         ''
           sh -x ./prepare-flavour-theme.sh ${finalAttrs.env.FLAVOUR}
@@ -872,6 +884,15 @@ beamPkgs.mixRelease (
       ];
 
       postBuild = lib.concatStringsSep "\n" [
+        # Description: give access to dependencies' `node_modules`.
+        ''
+          substituteInPlace assets/package.json \
+            --replace-fail "NODE_PATH=./node_modules:./js" \
+                           "NODE_PATH=${lib.concatMapStrings
+                                         (n: "../../${n}/assets/node_modules:")
+                                         (lib.attrNames finalAttrs.passthru.yarnBerryOfflineCaches)
+                                       }./node_modules:./js"
+        ''
         # See: justfile#_rel-compile-assets
         ''
           mix bonfire.gen_tailwind_sources
@@ -894,7 +915,7 @@ beamPkgs.mixRelease (
 
       preInstall = lib.concatStringsSep "\n" [
         ''
-          cp -ra ${finalAttrs.mixNixDeps.exla}/cache cache
+          cp -ra ${finalAttrs.mixNixDeps.exla}/cache .
         ''
       ];
 
