From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anubis: 1.21.3 -> 1.22.0
Date: Fri, 31 Oct 2025 04:09:32 +0000
Message-ID: <457147.patch.4059026ac1e2@nixpkgs.nixlore.dev>
In-Reply-To: <457147@nixpkgs.nixlore.dev>
References: <457147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457147/commits/4059026ac1e2ec12d645b7b3d94b10925f69fa7d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new preact challenge uses go generate and depends on the
node_modules directory being available. To make things easier and more
closely to how upstream builds things, I removed the xess package and
added some, lets be honest to ourselves, hacks to build the new things
without breaking the FODs.

Changelog: https://github.com/TecharoHQ/anubis/releases/tag/v1.22.0
Co-authored-by: Ryan Omasta <git@ryand.ca>
(cherry picked from commit a9df711087546c44e28a4a236071744939aabee7)
---
 pkgs/by-name/an/anubis/package.nix | 63 +++++++++++++++++-------------
 pkgs/by-name/an/anubis/update.sh   |  8 ----
 2 files changed, 35 insertions(+), 36 deletions(-)
 delete mode 100755 pkgs/by-name/an/anubis/update.sh

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 668fc4973a9e..98ebf26eb7ca 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -2,52 +2,44 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchNpmDeps,
   nixosTests,
   stdenv,
-  buildNpmPackage,
-
+  npmHooks,
+  nodejs,
   esbuild,
   brotli,
   zstd,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "anubis";
-  version = "1.21.3";
+  version = "1.22.0";
 
   src = fetchFromGitHub {
     owner = "TecharoHQ";
     repo = "anubis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CMFd9che+D1ot1Iqk0VcJmna0xIqHlRIvNnzYo+q+RU=";
+    hash = "sha256-LOYBl9r00AJljGvlacd506cLeMr8Ndh817/ZIw46Uu0=";
   };
 
-  vendorHash = "sha256-cWkC3Bqut5h3hHh5tPIPeHMnkwoqKMnG1x40uCtUIwI=";
+  vendorHash = "sha256-/iTAbwYSHTz9SrJ0vrAXsA+3yS0jUreJDF52gju9CgU=";
+
+  npmDeps = fetchNpmDeps {
+    name = "anubis-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-s+OxVf6Iysobfuo0nAh5qF157opD2sR5D+7awAx6GTs=";
+  };
 
   nativeBuildInputs = [
     esbuild
     brotli
     zstd
-  ];
-
-  xess = buildNpmPackage {
-    pname = "anubis-xess";
-    inherit (finalAttrs) version src;
-
-    npmDepsHash = "sha256-NJMUXGXcaY8l1WIbvCn+aIknVuagR7X8gRkme9xpYQ0=";
 
-    buildPhase = ''
-      runHook preBuild
-      npx postcss ./xess/xess.css -o xess.min.css
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      install -Dm644 xess.min.css $out/xess.min.css
-      runHook postInstall
-    '';
-  };
+    nodejs
+    npmHooks.npmConfigHook
+  ];
 
   subPackages = [ "cmd/anubis" ];
 
@@ -58,20 +50,35 @@ buildGoModule (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ "-extldflags=-static" ];
 
+  prePatch = ''
+    # we must forcefully disable the hook when creating the go vendor archive
+    if [[ $name =~ go-modules ]]; then
+      npmConfigHook() { true; }
+    fi
+  '';
+
   postPatch = ''
-    patchShebangs ./web/build.sh
+    patchShebangs ./web/build.sh ./lib/challenge/preact/build.sh
   '';
 
   preBuild = ''
-    go generate ./... && ./web/build.sh && cp -r ${finalAttrs.xess}/xess.min.css ./xess
+    # do not run when creating go vendor archive
+    if [[ ! $name =~ go-modules ]]; then
+      # https://github.com/TecharoHQ/anubis/blob/main/xess/build.sh
+      npx postcss ./xess/xess.css -o xess/xess.min.css
+      go generate ./...
+      ./web/build.sh
+    fi
   '';
 
   preCheck = ''
     export DONT_USE_NETWORK=1
   '';
 
-  passthru.tests = { inherit (nixosTests) anubis; };
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    tests = { inherit (nixosTests) anubis; };
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=^v(\\d+\\.\\d+\\.\\d+)$" ]; };
+  };
 
   meta = {
     description = "Weighs the soul of incoming HTTP requests using proof-of-work to stop AI crawlers";
diff --git a/pkgs/by-name/an/anubis/update.sh b/pkgs/by-name/an/anubis/update.sh
deleted file mode 100755
index fa62b90b82cc..000000000000
--- a/pkgs/by-name/an/anubis/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update
-
-set -euo pipefail
-
-nix-update anubis --src-only --version-regex='^v(\d+\.\d+\.\d+)$'
-nix-update anubis.xess --version=skip
-nix-update anubis --version=skip
