From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] netron: 9.0.9 -> 9.3.2
Date: Thu, 29 Oct 2026 01:01:18 +0000
Message-ID: <580329.patch.e2b11393223a@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/e2b11393223a50008e440ce6056109e00c4c4338
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switches to Electron 44, part of #576496.

(cherry picked from commit 82ac0f04b3ce58189bfe597dcbb7c3fdd287235e)
---
 pkgs/by-name/ne/netron/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ne/netron/package.nix b/pkgs/by-name/ne/netron/package.nix
index eaab9ed0c8ea..73a38254719d 100644
--- a/pkgs/by-name/ne/netron/package.nix
+++ b/pkgs/by-name/ne/netron/package.nix
@@ -2,36 +2,40 @@
   lib,
   stdenv,
   buildNpmPackage,
-  electron_42,
+  electron_44,
   fetchFromGitHub,
   jq,
   makeDesktopItem,
 }:
 
 let
-  electron = electron_42;
+  electron = electron_44;
   description = "Visualizer for neural network, deep learning and machine learning models";
   icon = "netron";
 
 in
 buildNpmPackage (finalAttrs: {
   pname = "netron";
-  version = "9.0.9";
+  version = "9.3.2";
 
   src = fetchFromGitHub {
     owner = "lutzroeder";
     repo = "netron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SNBNjMmOVkOpLGnzrXotUecQuEKii8bg22GPA1wiF3s=";
+    hash = "sha256-FIl6ZyHNBHOSpHoo8p8GRLfUblKb8cU+zjazGSpc5ww=";
   };
 
-  npmDepsHash = "sha256-KgMf4qWM8HeaZ6UQNVqLjbFZvlFZ/Y2YydI/dtGaeEw=";
+  npmDepsHash = "sha256-HDK504wNBNhZTUdLNxHK3GeXo2CcrnPCWb69mNiaebA=";
 
   nativeBuildInputs = [ jq ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  # tries to `npx install-electron` during fetching otherwise
+  env.NPM_CONFIG_IGNORE_SCRIPTS = "1";
 
-  makeCacheWritable = true;
+  # Do not run the default build script, it tries to do way too much that
+  # wouldn't work on NixOS and require patching.
+  dontNpmBuild = true;
 
   preBuild = ''
     if [[ $(jq --raw-output '.devDependencies.electron' < package.json | grep -E --only-matching '^[0-9]+') != ${lib.escapeShellArg (lib.versions.major electron.version)} ]]; then
@@ -40,10 +44,6 @@ buildNpmPackage (finalAttrs: {
     fi
   '';
 
-  # Do not run the default build script, it tries to do way too much that
-  # wouldn't work on NixOS and require patching.
-  dontNpmBuild = true;
-
   postBuild = ''
     npm exec electron-builder -- \
       --dir \
