From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bruno: 4.0.0 -> 4.3.0, add samirbgno as maintainer
Date: Fri, 23 Oct 2026 18:05:37 +0000
Message-ID: <577969.patch.bcfbffd99a56@nixpkgs.nixlore.dev>
In-Reply-To: <577969@nixpkgs.nixlore.dev>
References: <577969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577969/commits/bcfbffd99a564979f7efa7298af8c4e50f72f27f
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/usebruno/bruno/releases/tag/v4.3.0

bruno-cli shares src and npmDepsHash with bruno, so it also needs
npmDepsFetcherVersion and the bruno-sqlite prepare-script patch.
---
 pkgs/by-name/br/bruno-cli/package.nix | 19 ++++++++++++++++---
 pkgs/by-name/br/bruno/package.nix     | 16 +++++++++++-----
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index 1b9f25f19bf0..ec7f87bb4cd6 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -7,6 +7,8 @@
   bruno,
   pkg-config,
   pango,
+  jq,
+  moreutils,
   testers,
   bruno-cli,
 }:
@@ -20,7 +22,12 @@ buildNpmPackage {
   # since they only make releases and git tags for bruno,
   # we lie about bruno-cli's version and say it's the same as bruno's
   # to keep them in sync with easier maintenance
-  inherit (bruno) version src npmDepsHash;
+  inherit (bruno)
+    version
+    src
+    npmDepsHash
+    npmDepsFetcherVersion
+    ;
 
   # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
   nodejs = nodejs_22;
@@ -37,9 +44,14 @@ buildNpmPackage {
     pango
   ];
 
+  postPatch = ''
+    # prevent 'prepare' from invoking tsx before patchShebangs fixes the interpreter
+    ${jq}/bin/jq 'del(.scripts.prepare)' packages/bruno-sqlite/package.json | ${moreutils}/bin/sponge packages/bruno-sqlite/package.json
+  '';
+
   postConfigure = ''
-    # sh: line 1: /build/source/packages/bruno-converters/node_modules/.bin/rimraf: cannot execute: required file not found
-    patchShebangs packages/*/node_modules
+    # patch shebangs for node_modules binaries (rollup, tsx) to prevent bad interpreter errors
+    patchShebangs node_modules packages/*/node_modules
   '';
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
@@ -127,6 +139,7 @@ buildNpmPackage {
       kashw2
       mattpolzin
       water-sucks
+      samirbgno
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index c487d2c8a48b..5aca9aeb4c82 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -21,13 +21,13 @@
 
 buildNpmPackage rec {
   pname = "bruno";
-  version = "4.0.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "usebruno";
     repo = "bruno";
     tag = "v${version}";
-    hash = "sha256-M4oNx3nSe8hSAtZMVyXIW0qQIQkaOeQgpPsfjmmJ30E=";
+    hash = "sha256-VP7MrfmsH1A/p4Cik0T93+tENCAVYYCRPuPNxbNU/YA=";
 
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
@@ -36,7 +36,8 @@ buildNpmPackage rec {
 
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-Jrlpztg1JxuPaLD4O9elOaU1eFH3dmr6oWwi4Ch9Zv8=";
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-knLLTC6xAw1ycqYLYfNtnZsfTjRHuV6vAXc8JQ6u8HM=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [
@@ -81,11 +82,14 @@ buildNpmPackage rec {
     # disable remote image download to prevent network calls to comply with build sandboxing
     substituteInPlace packages/bruno-app/plugins/remote-images/loader.cjs \
       --replace-fail 'const urls = findRemoteImageUrls(source, domains);' 'const urls = [];'
+
+    # prevent 'prepare' from invoking tsx before patchShebangs fixes the interpreter
+    ${jq}/bin/jq 'del(.scripts.prepare)' packages/bruno-sqlite/package.json | ${moreutils}/bin/sponge packages/bruno-sqlite/package.json
   '';
 
   postConfigure = ''
-    # sh: line 1: /build/source/packages/bruno-common/node_modules/.bin/rollup: cannot execute: required file not found
-    patchShebangs packages/*/node_modules
+    # patch shebangs for node_modules binaries (rollup, tsx) to prevent bad interpreter errors
+    patchShebangs node_modules packages/*/node_modules
   '';
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
@@ -112,6 +116,7 @@ buildNpmPackage rec {
     npm run build --workspace=packages/bruno-query
     npm run build --workspace=packages/bruno-filestore
     npm run build --workspace=packages/bruno-requests
+    npm run build --workspace=packages/bruno-sqlite
 
     npm run sandbox:bundle-libraries --workspace=packages/bruno-js
 
@@ -203,6 +208,7 @@ buildNpmPackage rec {
       mattpolzin
       water-sucks
       starsep
+      samirbgno
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
