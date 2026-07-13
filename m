From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_20: drop
Date: Mon, 13 Jul 2026 13:17:35 +0000
Message-ID: <541445.patch.3f606b755e41@nixpkgs.nixlore.dev>
In-Reply-To: <541445@nixpkgs.nixlore.dev>
References: <541445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541445/commits/3f606b755e417d9596ad8fee9d1c6f49c38d042b
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-runner/package.nix     | 10 +--
 .../gyp-patches-pre-v22-import-sys.patch      | 24 ------
 pkgs/development/web/nodejs/gyp-patches.nix   | 29 -------
 pkgs/development/web/nodejs/v20.nix           | 86 -------------------
 pkgs/top-level/aliases.nix                    |  3 +
 pkgs/top-level/all-packages.nix               |  4 -
 6 files changed, 4 insertions(+), 152 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/gyp-patches-pre-v22-import-sys.patch
 delete mode 100644 pkgs/development/web/nodejs/gyp-patches.nix
 delete mode 100644 pkgs/development/web/nodejs/v20.nix

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index d88a6d2583be..5c7427c84f1b 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -17,10 +17,8 @@
   runtimeShell,
   # List of Node.js runtimes the package should support
   nodeRuntimes ? [
-    # Node.js 20.x has reached EOL and is marked as insecure in Nixpkgs, thus omitted here
     "node24"
   ],
-  nodejs_20,
   nodejs_24,
 }:
 
@@ -28,7 +26,7 @@
 assert builtins.all (
   x:
   builtins.elem x [
-    "node20"
+    # Node.js 20.x has reached EOL and was removed from Nixpkgs, thus omitted here
     "node24"
   ]
 ) nodeRuntimes;
@@ -250,9 +248,6 @@ buildDotnetModule (finalAttrs: {
     export GITHUB_ACTIONS_RUNNER_TRACE=1
     mkdir -p _layout/externals
   ''
-  + lib.optionalString (lib.elem "node20" nodeRuntimes) ''
-    ln -s ${nodejs_20} _layout/externals/node20
-  ''
   + lib.optionalString (lib.elem "node24" nodeRuntimes) ''
     ln -s ${nodejs_24} _layout/externals/node24
   '';
@@ -294,9 +289,6 @@ buildDotnetModule (finalAttrs: {
     # link the Alpine Node flavors.
     mkdir -p $out/lib/externals
   ''
-  + lib.optionalString (lib.elem "node20" nodeRuntimes) ''
-    ln -s ${nodejs_20} $out/lib/externals/node20
-  ''
   + lib.optionalString (lib.elem "node24" nodeRuntimes) ''
     ln -s ${nodejs_24} $out/lib/externals/node24
   ''
diff --git a/pkgs/development/web/nodejs/gyp-patches-pre-v22-import-sys.patch b/pkgs/development/web/nodejs/gyp-patches-pre-v22-import-sys.patch
deleted file mode 100644
index fa499c6491c7..000000000000
--- a/pkgs/development/web/nodejs/gyp-patches-pre-v22-import-sys.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-Add missing import statement for gyp-patches.nix.
-
---- a/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
-+++ b/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py
-@@ -25,6 +25,7 @@
- import os
- import re
- import subprocess
-+import sys
- import gyp
- import gyp.common
- import gyp.xcode_emulation
-
---- a/tools/gyp/pylib/gyp/generator/make.py
-+++ b/tools/gyp/pylib/gyp/generator/make.py
-@@ -25,6 +25,7 @@
- import os
- import re
- import subprocess
-+import sys
- import gyp
- import gyp.common
- import gyp.xcode_emulation
-
diff --git a/pkgs/development/web/nodejs/gyp-patches.nix b/pkgs/development/web/nodejs/gyp-patches.nix
deleted file mode 100644
index f41d1e1d5384..000000000000
--- a/pkgs/development/web/nodejs/gyp-patches.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  fetchpatch2,
-  patch_npm ? true,
-  patch_tools ? true,
-}:
-let
-  url = "https://github.com/nodejs/gyp-next/commit/8224deef984add7e7afe846cfb82c9d3fa6da1fb.patch?full_index=1";
-in
-lib.optionals patch_tools [
-  # Fixes builds with Nix sandbox on Darwin for gyp.
-  (fetchpatch2 {
-    inherit url;
-    hash = "sha256-kvCMpedjrY64BlaC1R0NVjk/vIVivYAGVgWwMEGeP6k=";
-    stripLen = 1;
-    extraPrefix = "tools/gyp/";
-  })
-]
-++ lib.optionals patch_npm [
-  (fetchpatch2 {
-    inherit url;
-    hash = "sha256-cXTwmCRHrNhuY1+3cD/EvU0CJ+1Nk4TRh6c3twvfaW8=";
-    stripLen = 1;
-    extraPrefix = "deps/npm/node_modules/node-gyp/gyp/";
-  })
-]
-++ [
-  ./gyp-patches-set-fallback-value-for-CLT-darwin.patch
-]
diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
deleted file mode 100644
index dbde28aa29ca..000000000000
--- a/pkgs/development/web/nodejs/v20.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  fetchpatch2,
-  openssl,
-  python3,
-}:
-
-let
-  buildNodejs = callPackage ./nodejs.nix {
-    inherit openssl;
-    python = python3;
-  };
-
-  gypPatches = callPackage ./gyp-patches.nix { } ++ [
-    # Fixes builds with Nix sandbox on Darwin for gyp.
-    # See https://github.com/NixOS/nixpkgs/issues/261820
-    # and https://github.com/nodejs/gyp-next/pull/216
-    (fetchpatch2 {
-      url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch?full_index=1";
-      hash = "sha256-iV9qvj0meZkgRzFNur2v1jtLZahbqvSJ237NoM8pPZc=";
-      stripLen = 1;
-      extraPrefix = "tools/gyp/";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch?full_index=1";
-      hash = "sha256-1iyeeAprmWpmLafvOOXW45iZ4jWFSloWJxQ0reAKBOo=";
-      stripLen = 1;
-      extraPrefix = "deps/npm/node_modules/node-gyp/gyp/";
-    })
-
-    ./gyp-patches-pre-v22-import-sys.patch
-  ];
-in
-buildNodejs {
-  version = "20.20.2";
-  sha256 = "7aeeacdb858299e09a3e0510d4bb8b266923894a9e3ac0058ba89d4ecf4a4cca";
-  patches = [
-    ./configure-emulator.patch
-    ./configure-armv6-vfpv2.patch
-    ./node-npm-build-npm-package-logic.patch
-    ./use-correct-env-in-tests.patch
-    ./use-nix-codesign.patch
-
-    # TODO: remove when included in a release
-    (fetchpatch2 {
-      url = "https://github.com/nodejs/node/commit/8caa1dcee63b2c6fd7a9edf9b9a6222b38a2cf62.patch?full_index=1";
-      hash = "sha256-DtN0bpYfo5twHz2GrLLgq4Bu2gFYTkNPMRKhrgeYRyA=";
-      includes = [ "test/parallel/test-setproctitle.js" ];
-    })
-    (fetchpatch2 {
-      url = "https://github.com/nodejs/node/commit/499a5c345165f0d4a94b98d08f1ace7268781564.patch?full_index=1";
-      hash = "sha256-wF4+CytC1OB5egJGOfLm1USsYY12f9kADymVrxotezE=";
-    })
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
-    # Fix builds with shared llhttp
-    (fetchpatch2 {
-      url = "https://github.com/nodejs/node/commit/ff3a028f8bf88da70dc79e1d7b7947a8d5a8548a.patch?full_index=1";
-      hash = "sha256-LJcO3RXVPnpbeuD87fiJ260m3BQXNk3+vvZkBMFUz5w=";
-    })
-    # update tests for nghttp2 1.65
-    ./deprecate-http2-priority-signaling.patch
-    (fetchpatch2 {
-      url = "https://github.com/nodejs/node/commit/a63126409ad4334dd5d838c39806f38c020748b9.diff?full_index=1";
-      hash = "sha256-lfq8PMNvrfJjlp0oE3rJkIsihln/Gcs1T/qgI3wW2kQ=";
-      includes = [ "test/*" ];
-    })
-    # Patch for nghttp2 1.69 support
-    (fetchpatch2 {
-      url = "https://github.com/nodejs/node/commit/ecbc22dc3709290dcaadf634a28d8307a75952ee.diff?full_index=1";
-      hash = "sha256-LwniqgKlG1IiqSzdP7UgBw3/9cn1jyz/jtx45yb6RWM=";
-      includes = [
-        "test/parallel/test-http2-misbehaving-flow-control-paused.js"
-        "test/parallel/test-http2-misbehaving-flow-control.js"
-      ];
-    })
-    (fetchpatch2 {
-      url = "https://github.com/nodejs/node/commit/4a32c00fb8dbe55c3bcf9ef43343968c9fe449e6.diff?full_index=1";
-      hash = "sha256-pex8ruwa4b/vWvfGA+nyN3JJP8NOturmwAQe4Rkd6nU=";
-      excludes = [ "tools/nix/*" ];
-    })
-  ]
-  ++ gypPatches;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a5bb5b418569..13258bc3a3a2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -577,6 +577,7 @@ mapAliases {
   copilot-language-server-fhs = warnAlias "The package set `copilot-language-server-fhs` has been renamed to `copilot-language-server`." copilot-language-server; # Added 2025-09-07
   copper = throw "'copper' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   cordless = throw "'cordless' has been removed due to being archived upstream. Consider using 'discordo' instead."; # Added 2025-06-07
+  corepack_20 = nodejs_20;
   corepack_latest = throw "'corepack_latest' has been removed, use 'corepack.override { nodejs-slim = pkgs.nodejs-slim_latest; }' instead"; # Added 2025-10-25
   coreth = throw "'coreth' has been moved to 'avalanchego' by upstream"; # Added 2026-01-15
   cosmic-applibrary = warnAlias "'cosmic-applibrary' has been renamed to 'cosmic-app-library'" cosmic-app-library; # Added 2026-07-01
@@ -1675,7 +1676,9 @@ mapAliases {
   nm-tray = throw "'nm-tray' has been removed, as it only works with Plasma 5"; # Added 2025-08-30
   nmapsi4 = throw "'nmapsi4' has been removed as it depended on qt5 webengine, which is EOL"; # Added 2026-04-25
   node2nix = throw "node2nix has been removed because it was only used to maintain the now-removed nodePackages set. Use the newer builders in nixpkgs instead, such as buildNpmPackage"; # Added 2026-03-03
+  nodejs-slim_20 = nodejs_20;
   nodejs-slim_25 = nodejs_25;
+  nodejs_20 = throw "Node.js 20 support was removed given upstream End-of-Life on 2026-04-30"; # Added 2026-07-13
   nodejs_25 = throw "Node.js 25 support was removed given upstream End-of-Life on 2026-06-01"; # Added 2026-04-26
   nodePackages = throw "nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available."; # Added 2026-03-03
   nodePackages_latest = throw "nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available."; # Added 2026-03-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73ab09a75de3..5c4837cb079b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2414,10 +2414,6 @@ with pkgs;
   nodejs = nodejs_24;
   nodejs-slim = nodejs-slim_24;
 
-  nodejs-slim_20 = callPackage ../development/web/nodejs/v20.nix { };
-  nodejs_20 = callPackage ../development/web/nodejs/symlink.nix { nodejs-slim = nodejs-slim_20; };
-  corepack_20 = callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs-slim_20; };
-
   nodejs-slim_22 = callPackage ../development/web/nodejs/v22.nix { };
   nodejs_22 = callPackage ../development/web/nodejs/symlink.nix { nodejs-slim = nodejs-slim_22; };
   corepack_22 = callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs-slim_22; };
