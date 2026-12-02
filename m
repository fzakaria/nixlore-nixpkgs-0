From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: run build-platform tools in src.postFetch
Date: Wed, 02 Dec 2026 21:57:29 +0000
Message-ID: <596821.patch.74fe85766571@nixpkgs.nixlore.dev>
In-Reply-To: <596821@nixpkgs.nixlore.dev>
References: <596821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596821/commits/74fe857665718e59824fd39bf53900427e9efa38
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interpolating a bare package refers to the package built for the host
platform, so cross builds cannot run it in postFetch. This only shows
when the fixed-output source is not cached. Interpolate the tools from
buildPackages instead.
---
 pkgs/by-name/ac/actions-languageserver/package.nix     | 10 ++++------
 pkgs/by-name/br/bruno/package.nix                      |  3 +--
 pkgs/by-name/du/duplicati/package.nix                  |  4 ++--
 pkgs/by-name/fi/firezone-server/package.nix            |  4 ++--
 pkgs/by-name/ga/garm/package.nix                       |  4 ++--
 pkgs/by-name/in/input-fonts/package.nix                |  9 ++++-----
 pkgs/by-name/ma/mattermost/package.nix                 |  9 ++++-----
 pkgs/by-name/ni/niimblue/package.nix                   |  4 ++--
 pkgs/by-name/op/opencommit/package.nix                 |  4 ++--
 pkgs/by-name/op/openobserve/package.nix                |  4 ++--
 pkgs/by-name/pl/plausible/package.nix                  |  3 +--
 pkgs/by-name/pm/pm2/package.nix                        |  4 ++--
 pkgs/by-name/pr/pragtical/package.nix                  |  8 +++++---
 pkgs/by-name/pr/protoc-gen-es/package.nix              |  4 ++--
 pkgs/by-name/rt/rtl/package.nix                        |  4 ++--
 pkgs/by-name/sn/snyk/package.nix                       |  4 ++--
 pkgs/by-name/zm/zmk-studio/package.nix                 |  4 ++--
 .../home-assistant-chip-wheels/default.nix             |  2 +-
 pkgs/development/rocm-modules/hipblaslt/default.nix    |  3 ++-
 19 files changed, 44 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/ac/actions-languageserver/package.nix b/pkgs/by-name/ac/actions-languageserver/package.nix
index 80bb3a95beb3..4d8b6dc14c8d 100644
--- a/pkgs/by-name/ac/actions-languageserver/package.nix
+++ b/pkgs/by-name/ac/actions-languageserver/package.nix
@@ -2,9 +2,7 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
-  npm-lockfile-fix,
-  jq,
-  moreutils,
+  buildPackages,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "actions-languageserver";
@@ -17,9 +15,9 @@ buildNpmPackage (finalAttrs: {
     tag = "release-v${finalAttrs.version}";
     hash = "sha256-FF8DhHxMaYG3dQmTn4fO45hJqf1ALBkrslBRcN5m+yE=";
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
-      ${lib.getExe jq} 'del(.packages[].devDependencies.["rest-api-description"])' $out/package-lock.json | ${moreutils}/bin/sponge $out/package-lock.json
-      ${lib.getExe jq} 'del(.devDependencies.["rest-api-description"])' $out/languageservice/package.json | ${moreutils}/bin/sponge $out/languageservice/package.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.jq} 'del(.packages[].devDependencies.["rest-api-description"])' $out/package-lock.json | ${lib.getExe' buildPackages.moreutils "sponge"} $out/package-lock.json
+      ${lib.getExe buildPackages.jq} 'del(.devDependencies.["rest-api-description"])' $out/languageservice/package.json | ${lib.getExe' buildPackages.moreutils "sponge"} $out/languageservice/package.json
     '';
   };
 
diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 33c7ebb4eaa4..9ba5d714d13b 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -13,7 +13,6 @@
   pixman,
   cairo,
   pango,
-  npm-lockfile-fix,
   buildPackages,
 }:
 
@@ -28,7 +27,7 @@ buildNpmPackage rec {
     hash = "sha256-YiQbP2pfHf0djA8IYk9JKljK2RKwLwT2UGiBNJCR9po=";
 
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index 81bdc20911ca..fd1c28e2c4a4 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   autoPatchelfHook,
   dotnetCorePackages,
-  npm-lockfile-fix,
+  buildPackages,
   dart-sass,
   icu,
   openssl,
@@ -35,7 +35,7 @@ let
       hash = ngclientHash;
 
       postFetch = ''
-        ${lib.getExe npm-lockfile-fix} -r $out/package-lock.json
+        ${lib.getExe buildPackages.npm-lockfile-fix} -r $out/package-lock.json
       '';
     };
 
diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
index 1322c7da4c64..3125fb93af34 100644
--- a/pkgs/by-name/fi/firezone-server/package.nix
+++ b/pkgs/by-name/fi/firezone-server/package.nix
@@ -3,7 +3,7 @@
   nixosTests,
   fetchFromGitHub,
   beam27Packages,
-  gitMinimal,
+  buildPackages,
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -27,7 +27,7 @@ beam27Packages.mixRelease rec {
       # This is necessary to allow sending mails via SMTP, as the default
       # SMTP adapter is current broken: https://github.com/swoosh/swoosh/issues/785
       postFetch = ''
-        ${lib.getExe gitMinimal} -C $out apply ${./0000-add-mua.patch}
+        ${lib.getExe buildPackages.gitMinimal} -C $out apply ${./0000-add-mua.patch}
       '';
     }
   }/elixir";
diff --git a/pkgs/by-name/ga/garm/package.nix b/pkgs/by-name/ga/garm/package.nix
index cca603b17c66..536809fdd382 100644
--- a/pkgs/by-name/ga/garm/package.nix
+++ b/pkgs/by-name/ga/garm/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
-  npm-lockfile-fix,
+  buildPackages,
   stdenv,
   nixosTests,
 }:
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-UAyS01NrvmTHWo603ICbsyxHpqWyLqPf8kppVrtwQPI=";
     # Add missing hashes to the lockfile, required by fetchNpmDeps.
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/webapp/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/webapp/package-lock.json
     '';
   };
 
diff --git a/pkgs/by-name/in/input-fonts/package.nix b/pkgs/by-name/in/input-fonts/package.nix
index 302fafdbc08a..fc0f37567fd0 100644
--- a/pkgs/by-name/in/input-fonts/package.nix
+++ b/pkgs/by-name/in/input-fonts/package.nix
@@ -5,8 +5,7 @@
   python3,
   config,
   acceptLicense ? config.input-fonts.acceptLicense or false,
-  parallel,
-  writeShellApplication,
+  buildPackages,
 }:
 
 let
@@ -50,9 +49,9 @@ stdenv.mkDerivation rec {
       # Reset the timestamp to release date for determinism.
       postFetch =
         let
-          ttf-fixup = writeShellApplication {
+          ttf-fixup = buildPackages.writeShellApplication {
             name = "ttf-fixup";
-            runtimeInputs = [ python3.pkgs.fonttools ];
+            runtimeInputs = [ python3.pythonOnBuildForHost.pkgs.fonttools ];
             text = ''
               if [ $# != 1 ]; then
                 echo "Usage: $0 <file.ttf>: Resets timestamp on <file.ttf> for determinism" >&2
@@ -70,7 +69,7 @@ stdenv.mkDerivation rec {
           };
         in
         ''
-          find $out/Input_Fonts -type f -name '*.ttf' -print0 | ${lib.getExe parallel} -0 -j $NIX_BUILD_CORES ${lib.getExe ttf-fixup} {}
+          find $out/Input_Fonts -type f -name '*.ttf' -print0 | ${lib.getExe buildPackages.parallel} -0 -j $NIX_BUILD_CORES ${lib.getExe ttf-fixup} {}
         '';
     };
 
diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 6a3958471c3d..fd4ba47e0f63 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -7,9 +7,8 @@
   buildNpmPackage,
   nodejs,
   nix-update-script,
-  npm-lockfile-fix,
+  buildPackages,
   fetchNpmDeps,
-  jq,
   nixosTests,
 
   latestVersionInfo ? null,
@@ -123,14 +122,14 @@ buildMattermost rec {
       cd $out/webapp
 
       # Remove "+..." suffixes on versions.
-      ${lib.getExe jq} '
+      ${lib.getExe buildPackages.jq} '
         def desuffix(version): version | gsub("^(?<prefix>[^\\+]+)\\+.*$"; "\(.prefix)");
         .packages |= map_values(if has("version") then .version = desuffix(.version) else . end)
       ' < package-lock.json > package-lock.fixed.json
 
       # Run the lockfile overlay, if present.
       ${lib.optionalString (versionInfo'.lockfileOverlay or null != null) ''
-        ${lib.getExe jq} ${lib.escapeShellArg ''
+        ${lib.getExe buildPackages.jq} ${lib.escapeShellArg ''
           # Unlock a dependency and let npm-lockfile-fix relock it.
           def unlock(root; dependency; path):
             root | .packages[path] |= del(.resolved, .integrity)
@@ -139,7 +138,7 @@ buildMattermost rec {
         ''} < package-lock.fixed.json > package-lock.overlaid.json
         mv package-lock.overlaid.json package-lock.fixed.json
       ''}
-      ${lib.getExe npm-lockfile-fix} package-lock.fixed.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} package-lock.fixed.json
 
       rm -f package-lock.json
       mv package-lock.fixed.json package-lock.json
diff --git a/pkgs/by-name/ni/niimblue/package.nix b/pkgs/by-name/ni/niimblue/package.nix
index cad69d8abc2a..495b95b31db5 100644
--- a/pkgs/by-name/ni/niimblue/package.nix
+++ b/pkgs/by-name/ni/niimblue/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  npm-lockfile-fix,
+  buildPackages,
 }:
 
 buildNpmPackage {
@@ -15,7 +15,7 @@ buildNpmPackage {
     rev = "89aed31a5162b282d2100dd2c2e3d90584153e41";
     hash = "sha256-3Vrph+AVBLDSlP29JfYrPBjmpBCiM+EtApthelEBggc=";
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
diff --git a/pkgs/by-name/op/opencommit/package.nix b/pkgs/by-name/op/opencommit/package.nix
index 79ea75b926b4..faa1bef7c38b 100644
--- a/pkgs/by-name/op/opencommit/package.nix
+++ b/pkgs/by-name/op/opencommit/package.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
-  npm-lockfile-fix,
+  buildPackages,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -19,7 +19,7 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-5mI7D+KUXkLLuRi18IqI+xOiW49YKNbvG6MkAzbfl6I=";
     postFetch = ''
       # Fix lockfile issues with bundled dependencies
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 48108cf13e1d..e69f2ad0557b 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -16,7 +16,7 @@
   zstd,
   versionCheckHook,
   buildNpmPackage,
-  npm-lockfile-fix,
+  buildPackages,
   gitUpdater,
   installShellFiles,
   # Enterprise Edition ships only as a prebuilt binary
@@ -144,7 +144,7 @@ else
         tag = "v${finalAttrs.version}";
         hash = "sha256-mJRhcrwpnDFE/XDQLB2ETC4095o3e5sqtPl6c0COji8=";
         postFetch = ''
-          ${lib.getExe npm-lockfile-fix} $out/web/package-lock.json
+          ${lib.getExe buildPackages.npm-lockfile-fix} $out/web/package-lock.json
         '';
       };
 
diff --git a/pkgs/by-name/pl/plausible/package.nix b/pkgs/by-name/pl/plausible/package.nix
index ccca6727d5ca..dbc3f0766751 100644
--- a/pkgs/by-name/pl/plausible/package.nix
+++ b/pkgs/by-name/pl/plausible/package.nix
@@ -7,7 +7,6 @@
   nodejs,
   runCommand,
   nixosTests,
-  npm-lockfile-fix,
   cmake,
   nix-update-script,
   brotli,
@@ -26,7 +25,7 @@ let
     rev = "v${version}";
     hash = "sha256-FbNy8kSAHciPHAWQ2uiWCW8ppCqViQe9tEko5wtmtYQ=";
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/assets/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/assets/package-lock.json
       sed -ie '
         /defp deps do/ {
           n
diff --git a/pkgs/by-name/pm/pm2/package.nix b/pkgs/by-name/pm/pm2/package.nix
index 00bd1e3dabeb..5a5d164316c8 100644
--- a/pkgs/by-name/pm/pm2/package.nix
+++ b/pkgs/by-name/pm/pm2/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  npm-lockfile-fix,
+  buildPackages,
 }:
 
 buildNpmPackage rec {
@@ -17,7 +17,7 @@ buildNpmPackage rec {
 
     # Requested patch upstream: https://github.com/Unitech/pm2/pull/5985
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
diff --git a/pkgs/by-name/pr/pragtical/package.nix b/pkgs/by-name/pr/pragtical/package.nix
index 5bd74f34eabd..d52e068f237a 100644
--- a/pkgs/by-name/pr/pragtical/package.nix
+++ b/pkgs/by-name/pr/pragtical/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
+  buildPackages,
   stdenv,
   fetchFromGitHub,
-  cacert,
   meson,
   ninja,
   pkg-config,
@@ -39,14 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     postFetch = ''
       cd "$out"
 
-      export NIX_SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+      # The CA bundle is platform-independent data. Taking it from
+      # buildPackages avoids cross-building cacert for it.
+      export NIX_SSL_CERT_FILE=${buildPackages.cacert}/etc/ssl/certs/ca-bundle.crt
 
       substituteInPlace subprojects/ppm.wrap \
         --replace-fail 'revision = head' 'revision = ${finalAttrs.pluginManagerRev}'
       substituteInPlace subprojects/linenoise.wrap \
         --replace-fail 'revision = master' 'revision = ${finalAttrs.linenoiseRev}'
 
-      ${lib.getExe meson} subprojects download \
+      ${lib.getExe buildPackages.meson} subprojects download \
         colors linenoise plugins ppm widget
 
       find subprojects -type d -name .git -prune -execdir rm -r {} +
diff --git a/pkgs/by-name/pr/protoc-gen-es/package.nix b/pkgs/by-name/pr/protoc-gen-es/package.nix
index 47409315b01b..07cd624c8dad 100644
--- a/pkgs/by-name/pr/protoc-gen-es/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-es/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  npm-lockfile-fix,
+  buildPackages,
 }:
 
 buildNpmPackage rec {
@@ -16,7 +16,7 @@ buildNpmPackage rec {
     hash = "sha256-+na4Gfnl+xfyeDO5r1WHgmG9SpDwamhfJvoFchAzhns=";
 
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 53eed5d83d7e..7342d719f6ad 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
   nodejs_24,
   nodejs-slim_24,
-  npm-lockfile-fix,
+  buildPackages,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -24,7 +24,7 @@ buildNpmPackage (finalAttrs: {
 
     # Upstream's lockfile omits resolved URLs and integrity hashes for most dependencies.
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index 9df3e4140a25..115d1499439d 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   nodejs_24,
-  npm-lockfile-fix,
+  buildPackages,
   testers,
   snyk,
 }:
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
 
     # TODO: Remove once https://github.com/snyk/cli/pull/6924 is released.
     postFetch = ''
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
diff --git a/pkgs/by-name/zm/zmk-studio/package.nix b/pkgs/by-name/zm/zmk-studio/package.nix
index 26c58acc189e..ed0234ea9053 100644
--- a/pkgs/by-name/zm/zmk-studio/package.nix
+++ b/pkgs/by-name/zm/zmk-studio/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   fetchNpmDeps,
-  npm-lockfile-fix,
+  buildPackages,
 
   cargo-tauri,
   makeBinaryWrapper,
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     postFetch = ''
       # add missing integrity fields to lockfile
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe buildPackages.npm-lockfile-fix} $out/package-lock.json
     '';
 
     hash = "sha256-7UwY+272JNqzQf1juOzDkiW2DNKHC5xg4cGguwAgwNc=";
diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 47ee6864fb91..ad4804522acc 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
       # Initialize only necessary submodules.
       cd connectedhomeip
-      ${python.interpreter} scripts/checkout_submodules.py --platform linux --shallow
+      ${python.pythonOnBuildForHost.interpreter} scripts/checkout_submodules.py --platform linux --shallow
 
       # Keep the output deterministic.
       cd $out
diff --git a/pkgs/development/rocm-modules/hipblaslt/default.nix b/pkgs/development/rocm-modules/hipblaslt/default.nix
index d24759510a5c..731a09d8758a 100644
--- a/pkgs/development/rocm-modules/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/hipblaslt/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   stdenv,
   fetchFromGitHub,
   cmake,
@@ -83,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     # Compress the 5ish GiB of yaml files so this .src is under output size limit
     postFetch = ''
-      find $out -name '*.yaml' -path '*/Tensile/Logic/*' -exec ${lib.getExe zstd} --rm {} \;
+      find $out -name '*.yaml' -path '*/Tensile/Logic/*' -exec ${lib.getExe buildPackages.zstd} --rm {} \;
     '';
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipblaslt";
