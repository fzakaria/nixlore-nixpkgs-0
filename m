From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] _2ship2harkinian: simplify fetchFromGithub
Date: Mon, 07 Dec 2026 07:29:24 +0000
Message-ID: <598642.patch.68838839f4df@nixpkgs.nixlore.dev>
In-Reply-To: <598642@nixpkgs.nixlore.dev>
References: <598642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598642/commits/68838839f4df8cfd44d03c214556ce838ac5a86e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e2d2ef7eea7180ab69d584a71d8f705c80c1a33)
---
 pkgs/by-name/_2/_2ship2harkinian/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index aba4d75269e4..ea161c9dca44 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -125,15 +125,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "2ship2harkinian";
     repo = "2ship2harkinian";
     tag = finalAttrs.version;
-    hash = "sha256-+8c6AolEjM7VDhlNTnMRoQMLze4DssARlHl33nJ1zM8=";
+    hash = "sha256-iG6CFVFQh/vZZZGVh3ogQO6CQFO9+RH4chLtolz7z/Q=";
     fetchSubmodules = true;
-    deepClone = true;
-    postFetch = ''
+    branchName = "develop-battler";
+    postCheckout = ''
       cd $out
       git branch --show-current > GIT_BRANCH
-      git rev-parse --short=7 HEAD > GIT_COMMIT_HASH
+      git rev-parse HEAD > GIT_COMMIT_HASH
       (git describe --tags --abbrev=0 --exact-match HEAD 2>/dev/null || echo "") > GIT_COMMIT_TAG
-      rm -rf .git
     '';
   };
 
@@ -222,10 +221,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postPatch = ''
-    substituteInPlace mm/src/boot/build.c.in \
-    --replace-fail "@CMAKE_PROJECT_GIT_BRANCH@" "$(cat GIT_BRANCH)" \
-    --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_HASH@" "$(cat GIT_COMMIT_HASH)" \
-    --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_TAG@" "$(cat GIT_COMMIT_TAG)"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "COMMAND git branch --show-current" "COMMAND cat GIT_BRANCH" \
+      --replace-fail "COMMAND git rev-parse HEAD" "COMMAND cat GIT_COMMIT_HASH" \
+      --replace-fail "COMMAND git describe --tags --abbrev=0 --exact-match HEAD" "COMMAND cat GIT_COMMIT_TAG"
   '';
 
   postBuild = ''
