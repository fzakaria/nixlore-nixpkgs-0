From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl: 0.15.16 -> 0.15.17
Date: Tue, 10 Nov 2026 13:31:39 +0000
Message-ID: <586087.patch.1f11af03365c@nixpkgs.nixlore.dev>
In-Reply-To: <586087@nixpkgs.nixlore.dev>
References: <586087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586087/commits/1f11af03365ccdde872ecc358bd6d9ed24e0ebe1
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl/package.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 6c052ff55928..53eed5d83d7e 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -5,8 +5,8 @@
   jq,
   makeWrapper,
   nix-update-script,
-  nodejs_22,
-  nodejs-slim_22,
+  nodejs_24,
+  nodejs-slim_24,
   npm-lockfile-fix,
 }:
 
@@ -14,13 +14,13 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rtl";
-  version = "0.15.16";
+  version = "0.15.17";
 
   src = fetchFromGitHub {
     owner = "Ride-The-Lightning";
     repo = "RTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GYggyQfb/OPjvanMe1PvFxxug7NR+7ulaOkv9OsfGgY=";
+    hash = "sha256-u/ok8DdIGEgB6m/+o2wi9YHv+Gr7yRiA9pM7yj447lU=";
 
     # Upstream's lockfile omits resolved URLs and integrity hashes for most dependencies.
     postFetch = ''
@@ -29,9 +29,10 @@ buildNpmPackage (finalAttrs: {
   };
 
   # Match upstream's Docker image and its supported Node.js versions.
-  nodejs = nodejs_22;
+  nodejs = nodejs_24;
 
-  npmDepsHash = "sha256-f/eZkZCVHX4yOIqp1Rnzjm4NlTWwYARkMaK7IxMdfJA=";
+  npmDepsHash = "sha256-la6umzjzE0CUYxbcw0CqAApsLA7d4OVpOZAtJB0n35M=";
+  # Some dependencies require Angular 21, while upstream still uses Angular 20.
   npmFlags = [ "--legacy-peer-deps" ];
   npmBuildScript = "buildfrontend";
 
@@ -40,6 +41,8 @@ buildNpmPackage (finalAttrs: {
     makeWrapper
   ];
 
+  buildInputs = [ nodejs-slim_24 ];
+
   env.CI = true;
 
   postPatch = ''
@@ -75,14 +78,25 @@ buildNpmPackage (finalAttrs: {
   '';
 
   postInstall = ''
+    # Replace the build-time Node.js shebangs with the slim runtime.
+    patchShebangs --host --update "$out/lib/node_modules/rtl/node_modules"
+
     # Keep the default configuration directory outside the Nix store.
-    makeWrapper ${lib.getExe nodejs-slim_22} $out/bin/rtl \
+    makeWrapper ${lib.getExe nodejs-slim_24} $out/bin/rtl \
       --set-default RTL_CONFIG_PATH . \
       --add-flags "$out/lib/node_modules/rtl/rtl.js"
 
     install -Dm644 Sample-RTL-Config.json $out/share/doc/rtl/Sample-RTL-Config.json
   '';
 
+  outputChecks.out.disallowedRequisites = [
+    nodejs_24
+    nodejs-slim_24.npm
+    nodejs-slim_24.corepack
+    nodejs-slim_24.python
+    finalAttrs.npmDeps
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
