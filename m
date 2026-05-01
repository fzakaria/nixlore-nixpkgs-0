From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: 8.0.2 -> 8.1.5; bump nodejs version from 20 to 24
Date: Fri, 01 May 2026 20:13:29 +0000
Message-ID: <515594.patch.f07457fd1676@nixpkgs.nixlore.dev>
In-Reply-To: <515594@nixpkgs.nixlore.dev>
References: <515594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515594/commits/f07457fd1676d548a1f3e7a6fc0d1479430d05d6
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #515284 by bumping nodejs version.
---
 pkgs/by-name/pe/peertube/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
index 7399c0ef32cb..10d9da3a894d 100644
--- a/pkgs/by-name/pe/peertube/package.nix
+++ b/pkgs/by-name/pe/peertube/package.nix
@@ -14,20 +14,20 @@
   which,
 
   # runtime
-  nodejs_20,
+  nodejs_24,
 
   # tests
   nixosTests,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "peertube";
-  version = "8.0.2";
+  version = "8.1.5";
 
   src = fetchFromGitHub {
     owner = "Chocobozzz";
     repo = "PeerTube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u4LDk9r88h3EqX6ZRMPCQmjOvfJDXwV2YYrKEkGBWgs=";
+    hash = "sha256-vLKjTn8tdHb/DUHj/w3ovXmRNzD8CMSKCaPleW+i7Tc=";
   };
 
   outputs = [
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-1CmfcDZ23oITP8GQGIBeZP4Z5AON0f3CtdHGnpZxHgQ=";
+    hash = "sha256-gvjk4OmKR6W/nllUCSaiX/lVXJSac9r04xr7fNiBftI=";
   };
 
   nativeBuildInputs = [
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    nodejs_20
+    nodejs_24
   ];
 
   preBuild = ''
@@ -79,11 +79,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Build PeerTube cli
     npm run build:peertube-cli
-    patchShebangs ~/apps/peertube-cli/dist/peertube.js
+    patchShebangs ~/apps/peertube-cli/dist/peertube.mjs
 
     # Build PeerTube runner
     npm run build:peertube-runner
-    patchShebangs ~/apps/peertube-runner/dist/peertube-runner.js
+    patchShebangs ~/apps/peertube-runner/dist/peertube-runner.mjs
 
     # Clean up declaration files
     find \
@@ -130,11 +130,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $cli/bin
     mv ~/apps/peertube-cli/{dist,node_modules,package.json} $cli
-    ln -s $cli/dist/peertube.js $cli/bin/peertube-cli
+    ln -s $cli/dist/peertube.mjs $cli/bin/peertube-cli
 
     mkdir -p $runner/bin
     mv ~/apps/peertube-runner/{dist,node_modules,package.json} $runner
-    ln -s $runner/dist/peertube-runner.js $runner/bin/peertube-runner
+    ln -s $runner/dist/peertube-runner.mjs $runner/bin/peertube-runner
 
     # Create static gzip and brotli files
     fd -e css -e eot -e html -e js -e json -e svg -e webmanifest -e xlf \
