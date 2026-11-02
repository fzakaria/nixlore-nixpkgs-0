From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bruno: unpin nodejs_22
Date: Mon, 02 Nov 2026 03:50:10 +0000
Message-ID: <582079.patch.b90d18a6fca3@nixpkgs.nixlore.dev>
In-Reply-To: <582079@nixpkgs.nixlore.dev>
References: <582079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582079/commits/b90d18a6fca30caa62e7d440a5afb39f2fda3150
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 5aca9aeb4c82..e7526e2c3448 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   buildNpmPackage,
   nix-update-script,
-  nodejs_22,
   electron,
   makeWrapper,
   copyDesktopItems,
@@ -34,8 +33,6 @@ buildNpmPackage rec {
     '';
   };
 
-  nodejs = nodejs_22;
-
   npmDepsFetcherVersion = 2;
   npmDepsHash = "sha256-knLLTC6xAw1ycqYLYfNtnZsfTjRHuV6vAXc8JQ6u8HM=";
   npmFlags = [ "--legacy-peer-deps" ];
@@ -94,16 +91,7 @@ buildNpmPackage rec {
 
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
