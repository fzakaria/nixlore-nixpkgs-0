From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] _2ship2harkinian: simplify fetchFromGithub
Date: Sun, 06 Dec 2026 22:06:51 +0000
Message-ID: <598488.patch.0e2d2ef7eea7@nixpkgs.nixlore.dev>
In-Reply-To: <598488@nixpkgs.nixlore.dev>
References: <598488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598488/commits/0e2d2ef7eea7180ab69d584a71d8f705c80c1a33
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_2/_2ship2harkinian/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index 2668e8fc1247..0287aa687572 100644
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
