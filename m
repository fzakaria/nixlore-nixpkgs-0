From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] logseq_2: 2.0.1 -> 2.0.2
Date: Mon, 23 Nov 2026 13:12:47 +0000
Message-ID: <592119.patch.2e438ca8206d@nixpkgs.nixlore.dev>
In-Reply-To: <592119@nixpkgs.nixlore.dev>
References: <592119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592119/commits/2e438ca8206d180f4d9f99fe2c7b9d9a88c75603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2ec4226d084bf3fa3a44afac173f3ea827edd17)
---
 pkgs/by-name/lo/logseq_2/bump-node-abi.patch | 64 ++++++++++++++++++++
 pkgs/by-name/lo/logseq_2/package.nix         | 56 ++++++++---------
 2 files changed, 90 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/lo/logseq_2/bump-node-abi.patch

diff --git a/pkgs/by-name/lo/logseq_2/bump-node-abi.patch b/pkgs/by-name/lo/logseq_2/bump-node-abi.patch
new file mode 100644
index 000000000000..16211193f990
--- /dev/null
+++ b/pkgs/by-name/lo/logseq_2/bump-node-abi.patch
@@ -0,0 +1,64 @@
+diff --git a/resources/package.json b/resources/package.json
+index a000b73..b97cf54 100644
+--- a/resources/package.json
++++ b/resources/package.json
+@@ -64,7 +64,7 @@
+     "@zvec/zvec": "0.5.0"
+   },
+   "resolutions": {
+-    "node-abi": "4.28.0"
++    "node-abi": "4.40.0"
+   },
+   "pnpm": {
+     "onlyBuiltDependencies": [
+diff --git a/resources/pnpm-lock.yaml b/resources/pnpm-lock.yaml
+index 49d38e1..1d350ec 100644
+--- a/resources/pnpm-lock.yaml
++++ b/resources/pnpm-lock.yaml
+@@ -5,7 +5,7 @@ settings:
+   excludeLinksFromLockfile: false
+ 
+ overrides:
+-  node-abi: 4.28.0
++  node-abi: 4.40.0
+ 
+ importers:
+ 
+@@ -1333,8 +1333,8 @@ packages:
+   nice-try@1.0.5:
+     resolution: {integrity: sha512-1nh45deeb5olNY7eX82BkPO7SSxR5SSYJiPTrTdFUVYwAl8CKMA5N9PjTYkHiRjisVcxcQ1HXdLhx2qxxJzLNQ==}
+ 
+-  node-abi@4.28.0:
+-    resolution: {integrity: sha512-Qfp5XZL1cJDOabOT8H5gnqMTmM4NjvYzHp4I/Kt/Sl76OVkOBBHRFlPspGV0hYvMoqQsypFjT/Yp7Km0beXW9g==}
++  node-abi@4.40.0:
++    resolution: {integrity: sha512-GuvqvtrOk+AC27RidBxBsMzVNkwNl7PjHgc4NXbmdvSVLgIUjpaqcG1FjNRYnt2Yn9Ytq+Ln37XsBaglUcte/w==}
+     engines: {node: '>=22.12.0'}
+ 
+   node-addon-api@4.3.0:
+@@ -2151,7 +2151,7 @@ snapshots:
+     dependencies:
+       '@malept/cross-spawn-promise': 2.0.0
+       debug: 4.4.3
+-      node-abi: 4.28.0
++      node-abi: 4.40.0
+       node-api-version: 0.2.1
+       node-gyp: 12.4.0
+       read-binary-file-arch: 1.0.6
+@@ -3482,7 +3482,7 @@ snapshots:
+ 
+   nice-try@1.0.5: {}
+ 
+-  node-abi@4.28.0:
++  node-abi@4.40.0:
+     dependencies:
+       semver: 7.7.4
+ 
+@@ -3657,7 +3657,7 @@ snapshots:
+       minimist: 1.2.8
+       mkdirp-classic: 0.5.3
+       napi-build-utils: 2.0.0
+-      node-abi: 4.28.0
++      node-abi: 4.40.0
+       pump: 3.0.4
+       rc: 1.2.8
+       simple-get: 4.0.1
diff --git a/pkgs/by-name/lo/logseq_2/package.nix b/pkgs/by-name/lo/logseq_2/package.nix
index d7ec73c4f78b..6077234cd3c6 100644
--- a/pkgs/by-name/lo/logseq_2/package.nix
+++ b/pkgs/by-name/lo/logseq_2/package.nix
@@ -25,28 +25,31 @@
   removeReferencesTo,
   xcbuild,
 
-  electron_42,
+  electron_43,
   libsecret,
 }:
 
 let
-  electron = electron_42;
+  electron = electron_43;
   pnpm = pnpm_10;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logseq";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "logseq";
     repo = "logseq";
     tag = finalAttrs.version;
-    hash = "sha256-egierIhPRm3J8NL1gAcAMvynzFTzoSzpeGN6m0aOSSI=";
+    hash = "sha256-rsVjF5LywZoQda9w6mobfnOdbZWo56inz/27jNzUTmo=";
   };
 
   patches = [
     # disable app-managed logseq-cli installation
     ./logseq-cli-install.patch
+
+    # make node-abi recognize electron versions above 42
+    ./bump-node-abi.patch
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -54,16 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) src patches;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-vkR6AbgdYA3GFZ54/CtcWwMIx9LBTMaadEpzMn9vgiQ=";
-  };
-
-  uiPnpmDeps = fetchPnpmDeps {
-    pname = "${finalAttrs.pname}-${finalAttrs.version}-ui";
-    inherit (finalAttrs) src patches;
-    inherit pnpm;
-    postPatch = "cd packages/ui";
-    fetcherVersion = 3;
-    hash = "sha256-g6W7Gsj4EF8D5dAbckD9d9kPJnA3cO/p936gy3A228g=";
+    hash = "sha256-xdEEk5N/G0wGHBYvFLe8N2EL66DYUpVpCSHkvvbsIuE=";
   };
 
   cliPnpmDeps = fetchPnpmDeps {
@@ -73,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     postPatch = "cd cli";
     pnpmInstallFlags = [ "--ignore-workspace" ];
     fetcherVersion = 3;
-    hash = "sha256-i5zJ+lvhcBF1CA1hFY4SlEg4p6IEfFrNPYTEYiFviiE=";
+    hash = "sha256-EWSyhc/6oJGMqz1vcfspJiOuQSzqTRS3Oyy/Fpg7Jrk=";
   };
 
   resourcesPnpmDeps = fetchPnpmDeps {
@@ -83,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     postPatch = "cd resources";
     pnpmInstallFlags = [ "--ignore-workspace" ];
     fetcherVersion = 3;
-    hash = "sha256-URY5YPQCh2ariqOtaa97IiL2iObrvkDh5wEuFgLqRRI=";
+    hash = "sha256-qSpEC2gTLn785MbJIfqJhtVjN4PObhbk9UxGJDw1wjs=";
   };
 
   clojureHome = stdenv.mkDerivation {
@@ -143,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     dontFixup = true;
 
-    outputHash = "sha256-CfeNntatIoDTCWlO532MXMzJvD2csgrN4kgJgOCIp5s=";
+    outputHash = "sha256-Iv/NFCmpMtkUHSlFAKGdZ4OHzQMMsOM7jTivYSTHgMQ=";
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
   };
@@ -202,7 +196,6 @@ stdenv.mkDerivation (finalAttrs: {
   env.LOGSEQ_BUILD_TIME = "1970-01-01T00:00:00Z";
 
   postConfigure = ''
-    pnpmDeps=$uiPnpmDeps pnpmRoot=packages/ui pnpmConfigHook
     pnpmDeps=$cliPnpmDeps pnpmRoot=cli pnpmInstallFlags="--ignore-workspace" pnpmConfigHook
     pnpmDeps=$resourcesPnpmDeps pnpmRoot=resources pnpmInstallFlags="--ignore-workspace" pnpmConfigHook
 
@@ -226,11 +219,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     export npm_config_nodedir=${electron.headers}
-    pnpm --dir packages/ui run build:ui
     pnpm run release-electron
 
     pushd static
 
+    # ensure electron-builder thinks workspaceRoot=static
+    # TODO: figure out a better solution
+    touch pnpm-workspace.yaml
+
     pnpm exec electron-builder \
       --dir \
       --config electron-builder.yml \
@@ -259,7 +255,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${lib.getExe electron} $out/bin/logseq \
       --set ELECTRON_RUN_AS_NODE 1 \
-      --add-flag "$out/share/logseq/resources/app.asar/js/logseq-cli.js"
+      --add-flag "$out/share/logseq/resources/app.asar/logseq-cli.js"
 
     remove-references-to -t ${nodejs-slim} "$out/share/logseq/resources/app.asar"
   ''
@@ -271,7 +267,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper "$out/Applications/Logseq.app/Contents/MacOS/Logseq" "$out/bin/logseq" \
       --set ELECTRON_RUN_AS_NODE 1 \
-      --add-flag "$out/Applications/Logseq.app/Contents/Resources/app.asar/js/logseq-cli.js"
+      --add-flag "$out/Applications/Logseq.app/Contents/Resources/app.asar/logseq-cli.js"
 
     remove-references-to -t ${nodejs-slim} "$out/Applications/Logseq.app/Contents/Resources/app.asar"
   ''
@@ -307,12 +303,12 @@ stdenv.mkDerivation (finalAttrs: {
     };
     melange-edn-melange = ocamlPackages.buildDunePackage {
       pname = "melange-edn-melange";
-      version = "0.5.0-unstable-2026-07-21";
+      version = "0.5.0-unstable-2026-08-06";
       src = fetchFromGitHub {
-        owner = "RCmerci";
+        owner = "logseq";
         repo = "melange-edn";
-        rev = "638b614d35d918a370643b43780c8e23ede96b41";
-        hash = "sha256-EUFORQk4GwqHBCBCwPrfhkNqBVlUyTjR+eymAgA9BeM=";
+        rev = "3cb79f278e972388a0a2b2ea1caec7a008a0b956";
+        hash = "sha256-mdkjo4csQrQw0uTYaQ2gjlGp2kHSjN3PL4ljFDDTwQ8=";
       };
       nativeBuildInputs = [ ocamlPackages.melange ];
       propagatedBuildInputs = [ ocamlPackages.melange ];
@@ -331,12 +327,12 @@ stdenv.mkDerivation (finalAttrs: {
     };
     melange-transit-melange = ocamlPackages.buildDunePackage {
       pname = "melange-transit-melange";
-      version = "0.1.0-unstable-2026-06-28";
+      version = "0.1.0-unstable-2026-09-23";
       src = fetchFromGitHub {
-        owner = "RCmerci";
+        owner = "logseq";
         repo = "melange-transit";
-        rev = "99fb9f1c5bebf4ba5fa6d2378cfc97dbf14b5378";
-        hash = "sha256-RFUbOSFKR8VEqwpm70Aii5Qh4qq2eO7yt4WXW+z3rlc=";
+        rev = "38ca92e299cf34c897d9a44091fe86e55b1315ee";
+        hash = "sha256-zF5cku6WcBA/tfh0oJ1469ekyI3ObrBsGY/4b0WLXNI=";
       };
       nativeBuildInputs = [ ocamlPackages.melange ];
       propagatedBuildInputs = [
@@ -348,7 +344,7 @@ stdenv.mkDerivation (finalAttrs: {
       pname = "rrbvec";
       version = "0-unstable-2026-07-12";
       src = fetchFromGitHub {
-        owner = "RCmerci";
+        owner = "logseq";
         repo = "rrbvec";
         rev = "dd5ce904f91d53235b5136f7a771f3f074c3971d";
         hash = "sha256-zYT7cMMWJivVSB6H/vUDnaajvUOYddh0MF2Zu/wIGq0=";
