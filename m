From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: run build-platform tools in patch hooks
Date: Wed, 02 Dec 2026 21:57:28 +0000
Message-ID: <596821.patch.be616777214b@nixpkgs.nixlore.dev>
In-Reply-To: <596821@nixpkgs.nixlore.dev>
References: <596821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596821/commits/be616777214bc0d10e09fa993c58be48ed792efc
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interpolating a bare package refers to the package built for the host
platform, so cross builds cannot run it in the patch phase. Where the
hook runs only in the package's own derivation, call the tool by name
from nativeBuildInputs. Where npmDeps or pnpmDeps rerun the hook,
interpolate it from buildPackages instead.
---
 pkgs/by-name/_9/_9router/package.nix                | 4 ++--
 pkgs/by-name/ac/actual-client/package.nix           | 5 ++---
 pkgs/by-name/ac/actual-server/package.nix           | 7 ++++---
 pkgs/by-name/au/auto-changelog/package.nix          | 4 ++--
 pkgs/by-name/br/bruno-cli/package.nix               | 5 ++---
 pkgs/by-name/br/bruno/package.nix                   | 9 ++++-----
 pkgs/by-name/ci/cinny-desktop/package.nix           | 6 ++++--
 pkgs/by-name/cp/cpuminer/package.nix                | 4 ++--
 pkgs/by-name/en/ente-web/package.nix                | 4 ++--
 pkgs/by-name/ep/epson-escpr/package.nix             | 5 ++++-
 pkgs/by-name/fa/factoriolab/package.nix             | 4 ++--
 pkgs/by-name/ge/gemini-cli/package.nix              | 5 +++--
 pkgs/by-name/gx/gxkb/package.nix                    | 3 ++-
 pkgs/by-name/ma/matrix-alertmanager/package.nix     | 4 ++--
 pkgs/by-name/mi/microsoft-rush/package.nix          | 6 +++---
 pkgs/by-name/no/node-red/package.nix                | 4 ++--
 pkgs/by-name/op/opengist/package.nix                | 5 ++---
 pkgs/by-name/op/openrefine/package.nix              | 4 ++--
 pkgs/by-name/ow/owmods-gui/package.nix              | 3 ++-
 pkgs/by-name/pr/project-graph/package.nix           | 2 +-
 pkgs/by-name/qu/quicktype/package.nix               | 4 ++--
 pkgs/by-name/ri/ride/package.nix                    | 5 ++---
 pkgs/by-name/tt/ttnn-visualizer/package.nix         | 3 ++-
 pkgs/by-name/ve/vega-cli/package.nix                | 3 ++-
 pkgs/by-name/xk/xkeyboard-config/custom.nix         | 2 +-
 pkgs/by-name/za/zammad/package.nix                  | 7 ++++++-
 pkgs/by-name/zx/zxtune/package.nix                  | 7 +++++--
 pkgs/development/python-modules/flaxlib/default.nix | 3 ++-
 pkgs/development/python-modules/manuf/default.nix   | 7 +++++--
 pkgs/development/python-modules/mip/default.nix     | 2 +-
 30 files changed, 77 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
index 7742f75a2397..587e278f78d2 100644
--- a/pkgs/by-name/_9/_9router/package.nix
+++ b/pkgs/by-name/_9/_9router/package.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   fetchzip,
   nix-update-script,
-  nodejs,
+  buildPackages,
 }:
 buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ buildNpmPackage (finalAttrs: {
   postPatch = ''
     # devDependencies only drive the upstream bundling step, which the tarball
     # has already run, and would pull in esbuild binaries for every platform.
-    ${lib.getExe' nodejs "node"} --eval '
+    ${lib.getExe buildPackages.nodejs} --eval '
       const pkg = require("./package.json");
       delete pkg.devDependencies;
       require("fs").writeFileSync("package.json", JSON.stringify(pkg, null, 2));
diff --git a/pkgs/by-name/ac/actual-client/package.nix b/pkgs/by-name/ac/actual-client/package.nix
index 74c3b4edabd4..5063672219db 100644
--- a/pkgs/by-name/ac/actual-client/package.nix
+++ b/pkgs/by-name/ac/actual-client/package.nix
@@ -4,7 +4,6 @@
   copyDesktopItems,
   electron_43,
   imagemagick,
-  jq,
   makeDesktopItem,
   makeWrapper,
   removeReferencesTo,
@@ -34,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     +
     # bash
     ''
-      cat <<< $(${lib.getExe jq} 'del(.build.beforePack, .build.electronFuses)' packages/desktop-electron/package.json) > packages/desktop-electron/package.json
+      cat <<< $(jq 'del(.build.beforePack, .build.electronFuses)' packages/desktop-electron/package.json) > packages/desktop-electron/package.json
     '';
 
   nativeBuildInputs = actual-server.nativeBuildInputs ++ [
@@ -48,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     # TODO: uncomment once actual updates their electron version to v42+
     # https://github.com/actualbudget/actual/issues/8767
     # verify electron version
-    # upstreamElectronMajor=$(${lib.getExe jq} -r '.devDependencies.electron | match("[0-9]+").string' packages/desktop-electron/package.json)
+    # upstreamElectronMajor=$(jq -r '.devDependencies.electron | match("[0-9]+").string' packages/desktop-electron/package.json)
     # if [[ "$upstreamElectronMajor" != "${lib.versions.major electron.version}" ]]; then
     #   echo "Electron major version mismatch: Actual expects $upstreamElectronMajor, nixpkgs provides ${electron.version}" >&2
     #   exit 1
diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index d57251cc172c..12827d126d3a 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     (yarn-berry.yarnBerryConfigHook.override { inherit nodejs; })
     (python3.withPackages (ps: [ ps.setuptools ])) # Used by node-gyp
     makeBinaryWrapper
+    jq
     # lage (used by `bin/package-browser`) shells out to `git ls-tree` to
     # compute file hashes for its build cache.
     git
@@ -83,13 +84,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Disable the postinstall script for `protoc-gen-js` because it tries to
     # use network in buildPhase. It's just used as a dev tool and the generated
     # protobuf code is committed in the repository.
-    cat <<< $(${lib.getExe jq} '.dependenciesMeta."protoc-gen-js".built = false' ./package.json) > ./package.json
+    cat <<< $(jq '.dependenciesMeta."protoc-gen-js".built = false' ./package.json) > ./package.json
 
     # Disable building @swc/core from source - use the pre-built binaries instead
-    cat <<< $(${lib.getExe jq} '.dependenciesMeta."@swc/core".built = false' ./package.json) > ./package.json
+    cat <<< $(jq '.dependenciesMeta."@swc/core".built = false' ./package.json) > ./package.json
 
     # Disable the install script for sharp to prevent it from trying to download binaries
-    cat <<< $(${lib.getExe jq} '.dependenciesMeta."sharp".built = false' ./package.json) > ./package.json
+    cat <<< $(jq '.dependenciesMeta."sharp".built = false' ./package.json) > ./package.json
   '';
 
   buildPhase = ''
diff --git a/pkgs/by-name/au/auto-changelog/package.nix b/pkgs/by-name/au/auto-changelog/package.nix
index 03c80080a0a3..37aa7a5e9634 100644
--- a/pkgs/by-name/au/auto-changelog/package.nix
+++ b/pkgs/by-name/au/auto-changelog/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  jq,
+  buildPackages,
   git,
   versionCheckHook,
   nix-update-script,
@@ -21,7 +21,7 @@ buildNpmPackage (finalAttrs: {
   # upstream doesn't ship a lockfile, the vendored one only covers runtime deps
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
-    ${lib.getExe jq} 'del(.devDependencies)' package.json > package.json.tmp
+    ${lib.getExe buildPackages.jq} 'del(.devDependencies)' package.json > package.json.tmp
     mv package.json.tmp package.json
   '';
 
diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index abf50a8fb31c..8ea633b5d33e 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -6,8 +6,7 @@
   bruno,
   pkg-config,
   pango,
-  jq,
-  moreutils,
+  buildPackages,
   testers,
   bruno-cli,
 }:
@@ -42,7 +41,7 @@ buildNpmPackage {
 
   postPatch = ''
     # prevent 'prepare' from invoking tsx before patchShebangs fixes the interpreter
-    ${jq}/bin/jq 'del(.scripts.prepare)' packages/bruno-sqlite/package.json | ${moreutils}/bin/sponge packages/bruno-sqlite/package.json
+    ${lib.getExe buildPackages.jq} 'del(.scripts.prepare)' packages/bruno-sqlite/package.json | ${lib.getExe' buildPackages.moreutils "sponge"} packages/bruno-sqlite/package.json
   '';
 
   postConfigure = ''
diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index fe5678178c0d..33c7ebb4eaa4 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -14,8 +14,7 @@
   cairo,
   pango,
   npm-lockfile-fix,
-  jq,
-  moreutils,
+  buildPackages,
 }:
 
 buildNpmPackage rec {
@@ -74,15 +73,15 @@ buildNpmPackage rec {
       --replace-fail "useTelemetry({ version });" ""
 
     # fix version reported in sidebar and about page
-    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-electron/package.json | ${moreutils}/bin/sponge packages/bruno-electron/package.json
-    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-app/package.json | ${moreutils}/bin/sponge packages/bruno-app/package.json
+    ${lib.getExe buildPackages.jq} '.version |= "${version}"' packages/bruno-electron/package.json | ${lib.getExe' buildPackages.moreutils "sponge"} packages/bruno-electron/package.json
+    ${lib.getExe buildPackages.jq} '.version |= "${version}"' packages/bruno-app/package.json | ${lib.getExe' buildPackages.moreutils "sponge"} packages/bruno-app/package.json
 
     # disable remote image download to prevent network calls to comply with build sandboxing
     substituteInPlace packages/bruno-app/plugins/remote-images/loader.cjs \
       --replace-fail 'const urls = findRemoteImageUrls(source, domains);' 'const urls = [];'
 
     # prevent 'prepare' from invoking tsx before patchShebangs fixes the interpreter
-    ${jq}/bin/jq 'del(.scripts.prepare)' packages/bruno-sqlite/package.json | ${moreutils}/bin/sponge packages/bruno-sqlite/package.json
+    ${lib.getExe buildPackages.jq} 'del(.scripts.prepare)' packages/bruno-sqlite/package.json | ${lib.getExe' buildPackages.moreutils "sponge"} packages/bruno-sqlite/package.json
   '';
 
   postConfigure = ''
diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 430a0fa02492..07048d050b54 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -43,9 +43,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       };
     in
     ''
-      ${lib.getExe jq} \
+      jq \
         '.build.frontendDist = "${cinny'}" | del(.build.beforeBuildCommand) | .bundle.createUpdaterArtifacts = false' tauri.conf.json \
-        | ${lib.getExe' moreutils "sponge"} tauri.conf.json
+        | sponge tauri.conf.json
     '';
 
   postInstall =
@@ -62,6 +62,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cargo-tauri.hook
+    jq
+    moreutils
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     desktop-file-utils
diff --git a/pkgs/by-name/cp/cpuminer/package.nix b/pkgs/by-name/cp/cpuminer/package.nix
index f8fc77cddc58..d9d5feb637a0 100644
--- a/pkgs/by-name/cp/cpuminer/package.nix
+++ b/pkgs/by-name/cp/cpuminer/package.nix
@@ -28,9 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  postPatch = if stdenv.cc.isClang then "${perl}/bin/perl ./nomacro.pl" else null;
+  postPatch = if stdenv.cc.isClang then "perl ./nomacro.pl" else null;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [ autoreconfHook ] ++ lib.optional stdenv.cc.isClang perl;
   buildInputs = [
     curl
     jansson
diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index b45dbe3bd26f..331d024c6e76 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -7,7 +7,7 @@
   nodejs,
   rustPlatform,
   rustc,
-  sd,
+  buildPackages,
   wasm-bindgen-cli_0_2_125,
   wasm-pack,
   writeScript,
@@ -86,7 +86,7 @@ buildNpmPackage (finalAttrs: {
     + lib.optionalString (enteMainUrl != null) ''
       for pattern in "https://web.ente.io" "https://ente.com" "https://ente.io" "https://photos.ente.com"; do
         mapfile -d "" -t files < <(grep -rlFZ -- "$pattern" apps/)
-        ${lib.getExe sd} -F -- "$pattern" ${lib.escapeShellArg enteMainUrl} "''${files[@]}"
+        ${lib.getExe buildPackages.sd} -F -- "$pattern" ${lib.escapeShellArg enteMainUrl} "''${files[@]}"
       done
     '';
 
diff --git a/pkgs/by-name/ep/epson-escpr/package.nix b/pkgs/by-name/ep/epson-escpr/package.nix
index a4b0696ee40a..20d884ec6195 100644
--- a/pkgs/by-name/ep/epson-escpr/package.nix
+++ b/pkgs/by-name/ep/epson-escpr/package.nix
@@ -27,10 +27,13 @@ stdenv.mkDerivation {
     ];
     sha256 = "sha256-hVbX4OXPe4y37Szju3uVdXlVdjX4DFSN/A2Emz3eCcQ=";
   };
+
+  nativeBuildInputs = [ dos2unix ];
+
   # the patches above are expecting unix line endings, but one of the files
   # being patched has dos line endings in the source tarball
   prePatch = ''
-    ${dos2unix}/bin/dos2unix lib/epson-escpr-api.h
+    dos2unix lib/epson-escpr-api.h
   '';
 
   patches = [
diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
index 30fad3aafff0..b1dfafdd0ad8 100644
--- a/pkgs/by-name/fa/factoriolab/package.nix
+++ b/pkgs/by-name/fa/factoriolab/package.nix
@@ -3,7 +3,7 @@
   dart-sass,
   fetchFromGitHub,
   lib,
-  jq,
+  buildPackages,
   makeWrapper,
   nix-update-script,
 }:
@@ -31,7 +31,7 @@ buildNpmPackage rec {
   # which is difficult as said fonts are not actually stable.
   # This disables font inlining completely in which case the fonts will be loaded on demand by your browser
   postPatch = ''
-    ${lib.getExe jq} '.projects.factoriolab.architect.build.options += { "optimization": {"fonts": false } }' ./angular.json > angular.json.new
+    ${lib.getExe buildPackages.jq} '.projects.factoriolab.architect.build.options += { "optimization": {"fonts": false } }' ./angular.json > angular.json.new
     mv -f angular.json.new angular.json
   '';
 
diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 2d9d3561760b..25984df4a8cf 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
@@ -49,10 +50,10 @@ buildNpmPackage (finalAttrs: {
 
   postPatch = ''
     # Remove node-pty dependency from package.json
-    ${jq}/bin/jq 'del(.optionalDependencies."node-pty")' package.json > package.json.tmp && mv package.json.tmp package.json
+    ${lib.getExe buildPackages.jq} 'del(.optionalDependencies."node-pty")' package.json > package.json.tmp && mv package.json.tmp package.json
 
     # Remove node-pty dependency from packages/core/package.json
-    ${jq}/bin/jq 'del(.optionalDependencies."node-pty")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
+    ${lib.getExe buildPackages.jq} 'del(.optionalDependencies."node-pty")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
 
     # Prefer the Nix ripgrep binary by prepending it to candidate paths
     substituteInPlace packages/core/src/tools/ripGrep.ts \
diff --git a/pkgs/by-name/gx/gxkb/package.nix b/pkgs/by-name/gx/gxkb/package.nix
index 2d87df489384..2cba651cd906 100644
--- a/pkgs/by-name/gx/gxkb/package.nix
+++ b/pkgs/by-name/gx/gxkb/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    git
   ];
   buildInputs = [
     gtk3
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
   };
 
   postPatch = ''
-    ${git}/bin/git apply ${p1}
+    git apply ${p1}
   '';
 
   meta = {
diff --git a/pkgs/by-name/ma/matrix-alertmanager/package.nix b/pkgs/by-name/ma/matrix-alertmanager/package.nix
index 140306cd191a..6400e47514f6 100644
--- a/pkgs/by-name/ma/matrix-alertmanager/package.nix
+++ b/pkgs/by-name/ma/matrix-alertmanager/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  jq,
+  buildPackages,
   nix-update-script,
 }:
 
@@ -18,7 +18,7 @@ buildNpmPackage rec {
   };
 
   postPatch = ''
-    ${lib.getExe jq} '. += {"bin": "src/app.js"}' package.json > package.json.tmp
+    ${lib.getExe buildPackages.jq} '. += {"bin": "src/app.js"}' package.json > package.json.tmp
     mv package.json.tmp package.json
   '';
 
diff --git a/pkgs/by-name/mi/microsoft-rush/package.nix b/pkgs/by-name/mi/microsoft-rush/package.nix
index b569137f2e27..03b8b129a182 100644
--- a/pkgs/by-name/mi/microsoft-rush/package.nix
+++ b/pkgs/by-name/mi/microsoft-rush/package.nix
@@ -8,7 +8,7 @@
   pnpmConfigHook,
   stdenv,
   testers,
-  yq,
+  buildPackages,
 }:
 
 let
@@ -39,14 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     # - We remove rush-specific overrides and checksums
     # - We set injectWorkspacePackages to true to avoid ERR_PNPM_LOCKFILE_CONFIG_MISMATCH
     # - We adjust the importer paths be relative to the root of the workspace instead of the common/temp/default subdirectory
-    ${lib.getExe yq} -y '
+    ${lib.getExe buildPackages.yq} -y '
       del(.overrides, .packageExtensionsChecksum, .pnpmfileChecksum)
       | .settings.injectWorkspacePackages = true
       | .importers |= with_entries(.key |= sub("^\\.\\./\\.\\./\\.\\./"; ""))
     ' common/config/subspaces/default/pnpm-lock.yaml > pnpm-lock.yaml
 
     # Since rush doesn't provide a committed pnpm workspace file, we synthesize one from the pnpm lock file
-    ${lib.getExe yq} -y \
+    ${lib.getExe buildPackages.yq} -y \
       '{ packages: (.importers | keys | map(select(. != "."))) }' \
       pnpm-lock.yaml > pnpm-workspace.yaml
   '';
diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index fc3efde5471a..986f53caa6df 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -1,7 +1,7 @@
 {
   buildNpmPackage,
   fetchFromGitHub,
-  jq,
+  buildPackages,
   lib,
   nixosTests,
   nix-update-script,
@@ -25,7 +25,7 @@ buildNpmPackage rec {
       packageDir = "packages/node_modules/node-red";
     in
     ''
-      ${lib.getExe jq} '. += {"bin": {"node-red": "${packageDir}/red.js", "node-red-pi": "${packageDir}/bin/node-red-pi"}}' package.json > package.json.tmp
+      ${lib.getExe buildPackages.jq} '. += {"bin": {"node-red": "${packageDir}/red.js", "node-red-pi": "${packageDir}/bin/node-red-pi"}}' package.json > package.json.tmp
       mv package.json.tmp package.json
     '';
 
diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index d9422d3fffbc..dca37a5c266b 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -4,8 +4,7 @@
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
-  moreutils,
-  jq,
+  buildPackages,
   git,
   writableTmpDirAsHomeHook,
 }:
@@ -28,7 +27,7 @@ buildGoModule (finalAttrs: {
 
     # npm complains of "invalid package". shrug. we can give it a version.
     postPatch = ''
-      ${lib.getExe jq} '.version = "${finalAttrs.version}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
+      ${lib.getExe buildPackages.jq} '.version = "${finalAttrs.version}"' package.json | ${lib.getExe' buildPackages.moreutils "sponge"} package.json
     '';
 
     installPhase = ''
diff --git a/pkgs/by-name/op/openrefine/package.nix b/pkgs/by-name/op/openrefine/package.nix
index f2ad7015c8c0..b7eb582e2431 100644
--- a/pkgs/by-name/op/openrefine/package.nix
+++ b/pkgs/by-name/op/openrefine/package.nix
@@ -4,7 +4,7 @@
   buildNpmPackage,
   curl,
   jdk,
-  jq,
+  buildPackages,
   makeWrapper,
   maven,
 }:
@@ -31,7 +31,7 @@ let
     # nativeBuildInputs through to fetchNpmDeps
     postPatch = ''
       NEW_PACKAGE_JSON=$(mktemp)
-      ${jq}/bin/jq '. + {version: $ENV.version}' package.json > $NEW_PACKAGE_JSON
+      ${lib.getExe buildPackages.jq} '. + {version: $ENV.version}' package.json > $NEW_PACKAGE_JSON
       cp $NEW_PACKAGE_JSON package.json
     '';
 
diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
index c241e851263c..a4bcb9b16317 100644
--- a/pkgs/by-name/ow/owmods-gui/package.nix
+++ b/pkgs/by-name/ow/owmods-gui/package.nix
@@ -68,6 +68,7 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [
     cargo-tauri.hook
+    jq
     pkg-config
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -97,7 +98,7 @@ rustPlatform.buildRustPackage {
   ) "gappsWrapperArgs+=(--prefix PATH : '${mono}/bin')";
 
   postPatch = ''
-    ${lib.getExe jq} \
+    jq \
       'del(.plugins.tauri.updater) | .build.frontendDist = "${frontend}" | del(.build.beforeBuildCommand) | .bundle.createUpdaterArtifacts = false' owmods_gui/backend/tauri.conf.json > owmods_gui/backend/new.tauri.conf.json;
     mv owmods_gui/backend/new.tauri.conf.json owmods_gui/backend/tauri.conf.json
   '';
diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
index 5d524c34ab55..125c065b3952 100644
--- a/pkgs/by-name/pr/project-graph/package.nix
+++ b/pkgs/by-name/pr/project-graph/package.nix
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     TAURI_CONFIG="app/src-tauri/tauri.conf.json"
     if [ -f "$TAURI_CONFIG" ]; then
       echo "Applying Tauri v2 sandbox patches via jq..."
-      ${jq}/bin/jq '.bundle.targets = [] | .bundle.createUpdaterArtifacts = false' "$TAURI_CONFIG" > temp.json && mv temp.json "$TAURI_CONFIG"
+      jq '.bundle.targets = [] | .bundle.createUpdaterArtifacts = false' "$TAURI_CONFIG" > temp.json && mv temp.json "$TAURI_CONFIG"
     fi
   '';
 
diff --git a/pkgs/by-name/qu/quicktype/package.nix b/pkgs/by-name/qu/quicktype/package.nix
index 8748012ccd02..174cfb24b340 100644
--- a/pkgs/by-name/qu/quicktype/package.nix
+++ b/pkgs/by-name/qu/quicktype/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  jq,
+  buildPackages,
   quicktype,
   testers,
 }:
@@ -19,7 +19,7 @@ buildNpmPackage rec {
   };
 
   postPatch = ''
-    cat <<< $(${jq}/bin/jq '.version = "${version}"' package.json) > package.json
+    cat <<< $(${lib.getExe buildPackages.jq} '.version = "${version}"' package.json) > package.json
   '';
 
   npmDepsHash = "sha256-RA4HVQfB/ge1aIKl9HiUT7vUM5n+Ro6N2D6xj1dgSu8=";
diff --git a/pkgs/by-name/ri/ride/package.nix b/pkgs/by-name/ri/ride/package.nix
index c6299c576a24..78d3a8a67c7e 100644
--- a/pkgs/by-name/ri/ride/package.nix
+++ b/pkgs/by-name/ri/ride/package.nix
@@ -4,8 +4,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   replaceVars,
-  jq,
-  moreutils,
+  buildPackages,
   zip,
   makeWrapper,
   copyDesktopItems,
@@ -41,7 +40,7 @@ buildNpmPackage rec {
 
   postPatch = ''
     # Remove spectron (it would download electron-chromedriver binaries)
-    ${jq}/bin/jq 'del(.devDependencies.spectron)' package.json | ${moreutils}/bin/sponge package.json
+    ${lib.getExe buildPackages.jq} 'del(.devDependencies.spectron)' package.json | ${lib.getExe' buildPackages.moreutils "sponge"} package.json
 
     pushd style
 
diff --git a/pkgs/by-name/tt/ttnn-visualizer/package.nix b/pkgs/by-name/tt/ttnn-visualizer/package.nix
index 8acfd3a6e91e..e473b2567c98 100644
--- a/pkgs/by-name/tt/ttnn-visualizer/package.nix
+++ b/pkgs/by-name/tt/ttnn-visualizer/package.nix
@@ -45,6 +45,7 @@ let
       nodejs_24
       pnpm_11
       pnpmConfigHook
+      python3
     ];
 
     env = {
@@ -56,7 +57,7 @@ let
     postPatch = ''
       ${patchNodeEngine}
 
-      ${python3}/bin/python - <<'PY'
+      python3 - <<'PY'
       import json
       from pathlib import Path
 
diff --git a/pkgs/by-name/ve/vega-cli/package.nix b/pkgs/by-name/ve/vega-cli/package.nix
index e3d63e3a9d7d..ae7b70c3acf2 100644
--- a/pkgs/by-name/ve/vega-cli/package.nix
+++ b/pkgs/by-name/ve/vega-cli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   buildNpmPackage,
   fetchFromGitHub,
   pkg-config,
@@ -27,7 +28,7 @@ buildNpmPackage (finalAttrs: {
       --replace-fail "npm run data" "true"
 
     # Patch lerna.json to not use nx
-    ${jq}/bin/jq '. + {useNx: false}' lerna.json > lerna.json.tmp
+    ${lib.getExe buildPackages.jq} '. + {useNx: false}' lerna.json > lerna.json.tmp
     mv lerna.json.tmp lerna.json
   '';
 
diff --git a/pkgs/by-name/xk/xkeyboard-config/custom.nix b/pkgs/by-name/xk/xkeyboard-config/custom.nix
index 0e5663009450..ee51e230ddf2 100644
--- a/pkgs/by-name/xk/xkeyboard-config/custom.nix
+++ b/pkgs/by-name/xk/xkeyboard-config/custom.nix
@@ -19,7 +19,7 @@ let
     ${lib.optionalString (layout.typesFile != null) "cp '${layout.typesFile}' 'types/${name}'"}
 
     # add model description
-    ${ed}/bin/ed -v rules/base.xml <<EOF
+    ed -v rules/base.xml <<EOF
     /<\/modelList>
     -
     a
diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 296e37c501e3..2f9922a17b17 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -32,11 +32,16 @@ let
       ./fix-sendmail-location.diff
     ];
 
+    nativeBuildInputs = [
+      jq
+      moreutils
+    ];
+
     postPatch = ''
       sed -i -e "s|ruby '3.4.[0-9]\+'|ruby '${ruby.version}'|" Gemfile
       sed -i -e "s|ruby 3.4.[0-9]\+p[0-9]\+|ruby ${ruby.version}|" Gemfile.lock
       sed -i -e "s|3.4.[0-9]\+|${ruby.version}|" .ruby-version
-      ${jq}/bin/jq '. += {name: "Zammad", version: "${version}"}' package.json | ${moreutils}/bin/sponge package.json
+      jq '. += {name: "Zammad", version: "${version}"}' package.json | sponge package.json
     '';
   };
 
diff --git a/pkgs/by-name/zx/zxtune/package.nix b/pkgs/by-name/zx/zxtune/package.nix
index a7a13cd6953b..a66b73ed4534 100644
--- a/pkgs/by-name/zx/zxtune/package.nix
+++ b/pkgs/by-name/zx/zxtune/package.nix
@@ -66,7 +66,10 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = lib.optionals withQt [
+  nativeBuildInputs = [
+    dos2unix
+  ]
+  ++ lib.optionals withQt [
     zip
     qt5.wrapQtAppsHook
     copyDesktopItems
@@ -76,7 +79,7 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     # update-vgm.patch : Hunk #1 FAILED at 18 (different line endings)
-    find 3rdparty/vgm/ -type f -exec ${dos2unix}/bin/dos2unix {} \;
+    find 3rdparty/vgm/ -type f -exec dos2unix {} \;
   '';
   patches = [
     # fix https://hydra.nixos.org/build/317966891
diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
index b9bf868d13b1..ffef45a4cfae 100644
--- a/pkgs/development/python-modules/flaxlib/default.nix
+++ b/pkgs/development/python-modules/flaxlib/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     expected_version="$version"
-    actual_version=$(${lib.getExe tomlq} --raw --file pyproject.toml "project.version")
+    actual_version=$(tq --raw --file pyproject.toml "project.version")
 
     if [ "$actual_version" != "$expected_version" ]; then
       echo -e "\n\tERROR:"
@@ -46,6 +46,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    tomlq
   ];
 
   env.CMAKE_PREFIX_PATH = "${nanobind}/${python.sitePackages}/nanobind";
diff --git a/pkgs/development/python-modules/manuf/default.nix b/pkgs/development/python-modules/manuf/default.nix
index 06704f6e7a58..c0a25021dc83 100644
--- a/pkgs/development/python-modules/manuf/default.nix
+++ b/pkgs/development/python-modules/manuf/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   buildPythonPackage,
   fetchFromGitHub,
   runCommand,
@@ -30,8 +31,10 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    ${lib.getExe wireshark-cli} -G manuf > manuf/manuf
-    cat ${wireshark-cli}/share/wireshark/wka >> manuf/manuf
+    tshark -G manuf > manuf/manuf
+    # wka is platform-independent data. Taking it from buildPackages avoids
+    # cross-building wireshark-cli for it.
+    cat ${buildPackages.wireshark-cli}/share/wireshark/wka >> manuf/manuf
   '';
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
index 740bcb34f29d..2bc600bbf483 100644
--- a/pkgs/development/python-modules/mip/default.nix
+++ b/pkgs/development/python-modules/mip/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   # Source files have CRLF terminators, which make patch error out when supplied
   # with diffs made on *nix machines
   prePatch = ''
-    find . -type f -exec ${dos2unix}/bin/dos2unix {} \;
+    find . -type f -exec dos2unix {} \;
   '';
 
   patches = [
