From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] shipwright: simplify fetchFromGithub
Date: Mon, 07 Dec 2026 07:29:25 +0000
Message-ID: <598642.patch.19d7db01cc82@nixpkgs.nixlore.dev>
In-Reply-To: <598642@nixpkgs.nixlore.dev>
References: <598642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598642/commits/19d7db01cc825dd493fcd933d252f089c8770f5c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 464ad70f7f968d7f7b1b58759db0775b387f4c0a)
---
 pkgs/by-name/sh/shipwright/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 5095ae5cbf8f..f8d4d0f7566f 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -130,15 +130,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "harbourmasters";
     repo = "shipwright";
     tag = finalAttrs.version;
-    hash = "sha256-EW7zU/oS8DZdbuKfsZLkDjiO9b+z70oSAsH4vvjJ0DU=";
+    hash = "sha256-ORMsS32vJ3sfiwZHkIKPzuhO4ienKtFoEfCy1LjIAic=";
     fetchSubmodules = true;
-    deepClone = true;
-    postFetch = ''
+    branchName = "develop-dewey";
+    postCheckout = ''
       cd $out
       git branch --show-current > GIT_BRANCH
-      git rev-parse --short=7 HEAD > GIT_COMMIT_HASH
+      git rev-parse HEAD > GIT_COMMIT_HASH
       (git describe --tags --abbrev=0 --exact-match HEAD 2>/dev/null || echo "") > GIT_COMMIT_TAG
-      rm -rf .git
     '';
   };
 
@@ -227,10 +226,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postPatch = ''
-    substituteInPlace soh/src/boot/build.c.in \
-    --replace-fail "@CMAKE_PROJECT_GIT_BRANCH@" "$(cat GIT_BRANCH)" \
-    --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_HASH@" "$(cat GIT_COMMIT_HASH)" \
-    --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_TAG@" "$(cat GIT_COMMIT_TAG)"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "COMMAND git branch --show-current" "COMMAND cat GIT_BRANCH" \
+      --replace-fail "COMMAND git rev-parse HEAD" "COMMAND cat GIT_COMMIT_HASH" \
+      --replace-fail "COMMAND git describe --tags --abbrev=0 --exact-match HEAD" "COMMAND cat GIT_COMMIT_TAG"
 
     # Use system zlib
     substituteInPlace torch/CMakeLists.txt \
