From: "Sebastian Kowalak" <sebastian@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paisa: nodejs_20 EOL -> nodejs_22
Date: Wed, 06 May 2026 10:51:59 +0000
Message-ID: <517265.patch.eb4f3c35113b@nixpkgs.nixlore.dev>
In-Reply-To: <517265@nixpkgs.nixlore.dev>
References: <517265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517265/commits/eb4f3c35113b49ebf7d8d5387a8856b7624919dd
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See NixOS#515284 for reference.
---
 pkgs/by-name/pa/paisa/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
index 0d5433b363be..a5379f97e915 100644
--- a/pkgs/by-name/pa/paisa/package.nix
+++ b/pkgs/by-name/pa/paisa/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_20,
+  nodejs_22,
   versionCheckHook,
   node-gyp,
   python3,
@@ -20,10 +20,7 @@
 }:
 
 let
-  # paisa docker builds with nodejs 22, but we need node 20 so we can build
-  # node-canvas from source (which currently fails with nodejs 22 due to some
-  # deprecations in the v8 javascript engine and nan c++
-  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_20; };
+  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_22; };
 in
 buildGoModule (finalAttrs: {
   pname = "paisa";
@@ -45,6 +42,12 @@ buildGoModule (finalAttrs: {
 
     npmDepsHash = "sha256-86LvGTSs2PaxrYMGaU7yOUGiAMZY1MfFIexpYVNwvZ8=";
 
+    # canvas fails to build with Node 22 (upstream nan/V8 incompatibility).
+    # It is only used client-side via pdf-js, so the native binding is never
+    # loaded. Other install scripts in this tree are no-ops or re-run during
+    # `vite build`. See Automattic/node-canvas#2448.
+    npmFlags = [ "--ignore-scripts" ];
+
     buildInputs = [
       # needed for building node-canvas from source which is a dependency of
       # pdfjs
@@ -92,11 +95,6 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
-    # package is marked as broken on darwin, because due to upgrades to the
-    # darwin clang compiler the native node-addon-api cannot be built anymore.
-    # this can only be fixed by upstream upgrading dependencies (especially
-    # node-gyp and node-addon-api).
-    broken = stdenv.isDarwin;
     homepage = "https://paisa.fyi/";
     changelog = "https://github.com/ananthakumaran/paisa/releases/tag/v${finalAttrs.version}";
     description = "Personal finance manager, building on top of the ledger double entry accounting tool";
