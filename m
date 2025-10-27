From: "Josh Heinrichs" <josh.heinrichs@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite-cli: 1.7.2 -> 1.7.5
Date: Mon, 27 Oct 2025 23:56:31 +0000
Message-ID: <456325.patch.de62bf0baf93@nixpkgs.nixlore.dev>
In-Reply-To: <456325@nixpkgs.nixlore.dev>
References: <456325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456325/commits/de62bf0baf93808ad4709ea94ef666dbeca4a45c
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic updates were added in 1.7.4[1]. Since this feature isn't
conducive with nix, I've disabled it via an environment variable.

[1] https://graphite.dev/docs/cli-changelog#1-7-4
---
 pkgs/by-name/gr/graphite-cli/package-lock.json |  4 ++--
 pkgs/by-name/gr/graphite-cli/package.nix       | 14 ++++++++++----
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/graphite-cli/package-lock.json b/pkgs/by-name/gr/graphite-cli/package-lock.json
index e69d407354b0..f26e7c553ff4 100644
--- a/pkgs/by-name/gr/graphite-cli/package-lock.json
+++ b/pkgs/by-name/gr/graphite-cli/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "@withgraphite/graphite-cli",
-  "version": "1.7.2",
+  "version": "1.7.5",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "@withgraphite/graphite-cli",
-      "version": "1.7.2",
+      "version": "1.7.5",
       "hasInstallScript": true,
       "license": "None",
       "dependencies": {
diff --git a/pkgs/by-name/gr/graphite-cli/package.nix b/pkgs/by-name/gr/graphite-cli/package.nix
index 6ca571867814..da3635612983 100644
--- a/pkgs/by-name/gr/graphite-cli/package.nix
+++ b/pkgs/by-name/gr/graphite-cli/package.nix
@@ -4,19 +4,20 @@
   buildNpmPackage,
   fetchurl,
   git,
+  makeBinaryWrapper,
   installShellFiles,
 }:
 
 buildNpmPackage rec {
   pname = "graphite-cli";
-  version = "1.7.2";
+  version = "1.7.5";
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@withgraphite/graphite-cli/-/graphite-cli-${version}.tgz";
-    hash = "sha256-FoQvtywam4AXAavRtwfoTMaaMijW67hp317VLupCaCI=";
+    hash = "sha256-P9hqSriOe+UHF9tjJMiX2X0M7WGG5A+ZLYo3emvdP9Q=";
   };
 
-  npmDepsHash = "sha256-POWRxgrny27+7ymrhP5iFPBYzCmjCDWB8jGmOSieq0k=";
+  npmDepsHash = "sha256-HXdJAKfIMq4iclIxQHLHVOyHkab7j+7R+NayWKDw6S0=";
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
@@ -24,12 +25,17 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [
     git
+    makeBinaryWrapper
     installShellFiles
   ];
 
   dontNpmBuild = true;
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  postInstall = ''
+    wrapProgram $out/bin/gt \
+      --set GRAPHITE_DISABLE_UPGRADE_PROMPT 1
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd gt \
       --bash <($out/bin/gt completion) \
       --fish <(GT_PAGER= $out/bin/gt fish) \
