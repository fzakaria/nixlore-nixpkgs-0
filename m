From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/29] hello, layers.buildNpmPackage: merge master updates into `mkPackage` form
Date: Sat, 11 Apr 2026 15:42:03 +0000
Message-ID: <509008.patch.a20976eec066@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/a20976eec0663b9a9cb51cc54505d140951f49a1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merges post-rebase changes lost during conflict resolution of the
single-fixpoint PR:

- `hello`: bump to 2.12.3 with current hash, add gnulib cygwin patch,
  add `identifiers.cpeParts.vendor`
- `layers.buildNpmPackage`: default `deps.nodejs` from the layer argument
  so callers don't have to wire it up explicitly
---
 pkgs/build-support/node/build-npm-package/layer.nix | 1 +
 pkgs/by-name/he/hello/package.nix                   | 8 ++++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/layer.nix b/pkgs/build-support/node/build-npm-package/layer.nix
index 582ec6cebe87..ca1c96a9db01 100644
--- a/pkgs/build-support/node/build-npm-package/layer.nix
+++ b/pkgs/build-support/node/build-npm-package/layer.nix
@@ -28,6 +28,7 @@ let
 in
 {
   deps = {
+    nodejs = nodejs;
     inherit (deps.nodejs) fetchNpmDeps;
     npmHooks = buildPackages.npmHooks.override {
       inherit (deps) nodejs;
diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 8f7b7b85a3ef..56f7ba183393 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -8,19 +8,22 @@ mkPackage (
     lib,
     callPackage,
     versionCheckHook,
+    gnulib,
   }:
   [
     (layers.derivation { inherit stdenv; })
     (this: old: {
       name = "hello";
-      version = "2.12.1";
+      version = "2.12.3";
 
       setup = old.setup or { } // {
         src = fetchurl {
           url = "mirror://gnu/hello/hello-${this.version}.tar.gz";
-          hash = "sha256-jZkUKv2SV28wsM18tCqNxoCZmLxdYH2Idh9RLibH2yA=";
+          hash = "sha256-DV9gFUOC/uELEUocNOeF2LH0kgc64tOm97FHaHs2aqA=";
         };
 
+        patches = lib.optional stdenv.hostPlatform.isCygwin gnulib.patches.memcpy-fix-backport-250512;
+
         doCheck = true;
         doInstallCheck = true;
         nativeInstallCheckInputs = [
@@ -65,6 +68,7 @@ mkPackage (
         maintainers = with lib.maintainers; [ stv0g ];
         mainProgram = "hello";
         platforms = lib.platforms.all;
+        identifiers.cpeParts.vendor = "gnu";
       };
     })
   ]
