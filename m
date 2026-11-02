From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bruno-cli: unpin nodejs_22
Date: Mon, 02 Nov 2026 03:50:11 +0000
Message-ID: <582079.patch.5679a190fd82@nixpkgs.nixlore.dev>
In-Reply-To: <582079@nixpkgs.nixlore.dev>
References: <582079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582079/commits/5679a190fd8271062d0514a64b53e9617838dfa5
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno-cli/package.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index ec7f87bb4cd6..c0441bdccf7d 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   clang_20,
   buildNpmPackage,
-  nodejs_22,
   bruno,
   pkg-config,
   pango,
@@ -29,9 +28,6 @@ buildNpmPackage {
     npmDepsFetcherVersion
     ;
 
-  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
-  nodejs = nodejs_22;
-
   npmWorkspace = "packages/bruno-cli";
   npmFlags = [ "--legacy-peer-deps" ];
 
@@ -56,16 +52,7 @@ buildNpmPackage {
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
 
-  # remove giflib dependency
   npmRebuildFlags = [ "--ignore-scripts" ];
-  preBuild = ''
-    # upstream keeps removing and adding back canvas, only patch it when it is present
-    if [[ -e node_modules/canvas/binding.gyp ]]; then
-      substituteInPlace node_modules/canvas/binding.gyp \
-        --replace-fail "'with_gif%': '<!(node ./util/has_lib.js gif)'" "'with_gif%': 'false'"
-      npm rebuild
-    fi
-  '';
 
   buildPhase = ''
     runHook preBuild
