From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] bonfire: move `iconify_ex` to `yarnBerryOfflineCaches`
Date: Fri, 07 Aug 2026 02:45:53 +0000
Message-ID: <550073.patch.10eecf523ae9@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/10eecf523ae99a17a4258feb10bf58a8ca34ad01
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deps/iconify_ex/yarnOfflineCache.hash     |  1 -
 .../deps/iconify_ex/yarnOfflineCache.hash     |  1 -
 .../deps/iconify_ex/yarnOfflineCache.hash     |  1 -
 pkgs/by-name/bo/bonfire/generic.nix           | 47 +------------------
 4 files changed, 2 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/yarnOfflineCache.hash
 delete mode 100644 pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/yarnOfflineCache.hash
 delete mode 100644 pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/yarnOfflineCache.hash

diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/yarnOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/yarnOfflineCache.hash
deleted file mode 100644
index 16c6bb83a56c..000000000000
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/yarnOfflineCache.hash
+++ /dev/null
@@ -1 +0,0 @@
-sha256-XeWWGCwLyoyr46DOXx2V2M/BgWEx83wRUm9bU2lnRYI=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/yarnOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/yarnOfflineCache.hash
deleted file mode 100644
index 16c6bb83a56c..000000000000
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/yarnOfflineCache.hash
+++ /dev/null
@@ -1 +0,0 @@
-sha256-XeWWGCwLyoyr46DOXx2V2M/BgWEx83wRUm9bU2lnRYI=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/yarnOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/yarnOfflineCache.hash
deleted file mode 100644
index 16c6bb83a56c..000000000000
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/yarnOfflineCache.hash
+++ /dev/null
@@ -1 +0,0 @@
-sha256-XeWWGCwLyoyr46DOXx2V2M/BgWEx83wRUm9bU2lnRYI=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index f6cddf83f1fa..84a7b0155110 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -6,7 +6,6 @@
   cargo,
   cmake,
   fetchFromGitHub,
-  fetchYarnDeps,
   fetchgit,
   just,
   lib,
@@ -19,7 +18,6 @@
   rustPlatform,
   stdenv,
   writeShellApplication,
-  yarn,
   yarn-berry_4,
   yarnConfigHook,
 
@@ -245,35 +243,11 @@ beamPkgs.mixRelease (
           };
         };
 
-        yarnOfflineCaches =
-          lib.genAttrs
-            (lib.filter (pname: lib.hasAttr pname finalAttrs.mixNixDeps) [
-              "iconify_ex"
-            ])
-            (pname: {
-              package = fetchYarnDeps {
-                name = "${pname}-yarn-deps";
-                yarnLock = "${finalAttrs.mixNixDeps.${pname}}/src/assets/yarn.lock";
-                hash = lib.readFile (
-                  extensions/. + "/${finalAttrs.env.FLAVOUR}/deps/${pname}/yarnOfflineCache.hash"
-                );
-              };
-              updateScript = writeShellApplication {
-                name = "${pname}-update";
-                runtimeInputs = [ nurl ];
-                text = ''
-                  set -eux
-                  mkdir -p "pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/${pname}/"
-                  nurl --hash --expr 'let pkgs = import ./. {}; in
-                    pkgs.bonfire-${finalAttrs.env.FLAVOUR}.yarnOfflineCaches.${pname}.package
-                  ' >'pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/${pname}/yarnOfflineCache.hash'
-                '';
-              };
-            });
         yarn-berry = yarn-berry_4;
         yarnBerryOfflineCaches =
           lib.genAttrs
             (lib.filter (pname: finalAttrs.mixNixDeps ? "${pname}") [
+              "iconify_ex"
               "bonfire_editor_milkdown"
               "bonfire_geolocate"
               "bonfire_ui_common"
@@ -345,7 +319,6 @@ beamPkgs.mixRelease (
                   # can be used by the packages in yarn's caches.
                   [
                     finalAttrs.mixNixDeps
-                    finalAttrs.passthru.yarnOfflineCaches
                     finalAttrs.passthru.yarnBerryOfflineCaches
                   ]
 
@@ -790,13 +763,11 @@ beamPkgs.mixRelease (
 
       nativeBuildInputs = [
         finalAttrs.passthru.yarn-berry.yarnBerryConfigHook
-        yarnConfigHook
         nodejs
       ];
 
-      # Explanation: to run `yarnConfigHook` and `yarnBerryConfigHook`
+      # Explanation: to run `yarnBerryConfigHook`
       # multiple times manually in `preBuild`.
-      dontYarnInstallDeps = true;
       dontYarnBerryInstallDeps = true;
 
       patches = [
@@ -854,20 +825,6 @@ beamPkgs.mixRelease (
         ''
           mkdir -p deps
         ''
-        # Explanation: those yarn assets are not real libraries,
-        # they can only be built in bonfire-app.
-        # Explanation(correctness): /src is used instead of .src to be sure to have any patch applied.
-        (lib.concatMapStringsSep "\n" (dep: ''
-          rm -rf deps/${dep}
-          cp --no-preserve=mode -r \
-            ${finalAttrs.mixNixDeps.${dep}}/src \
-            deps/${dep}
-          pushd deps/${dep}/assets
-          yarnOfflineCache="${finalAttrs.passthru.yarnOfflineCaches.${dep}.package}" \
-          PATH="${lib.makeBinPath [ yarn ]}:$PATH" \
-          yarnConfigHook
-          popd
-        '') (lib.attrNames finalAttrs.passthru.yarnOfflineCaches))
 
         # Explanation: same but for yarn-berry assets.
         # Note that /src is used instead of .src to be sure to have any patch applied,
