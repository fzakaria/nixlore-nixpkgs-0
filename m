From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lighthouse-bk64: simplify fetchFromGithub
Date: Mon, 07 Dec 2026 07:29:26 +0000
Message-ID: <598642.patch.e37f467bff6f@nixpkgs.nixlore.dev>
In-Reply-To: <598642@nixpkgs.nixlore.dev>
References: <598642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598642/commits/e37f467bff6fccab737649ae756c65e0b7fae65a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32ba5eb986d0c8d4a06c8386d7f5dcbf5c742d0f)
---
 pkgs/by-name/li/lighthouse-bk64/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/lighthouse-bk64/package.nix b/pkgs/by-name/li/lighthouse-bk64/package.nix
index 392aecbbe1fc..38ea6940f4e4 100644
--- a/pkgs/by-name/li/lighthouse-bk64/package.nix
+++ b/pkgs/by-name/li/lighthouse-bk64/package.nix
@@ -95,15 +95,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "HarbourMasters";
     repo = "lighthouse";
     tag = finalAttrs.version;
-    hash = "sha256-lAeVGOxBSNo2EAXiysNscx08hv+LONsNXNS6X042Zb0=";
+    hash = "sha256-bSyXpP2IVIvqLvCAtLU4LnVGx3dX3R9NSMe5dqT1TyE=";
     fetchSubmodules = true;
-    deepClone = true;
-    postFetch = ''
+    branchName = "develop";
+    postCheckout = ''
       cd $out
       git branch --show-current > GIT_BRANCH
-      git rev-parse --short=7 HEAD > GIT_COMMIT_HASH
+      git rev-parse HEAD > GIT_COMMIT_HASH
       (git describe --tags --abbrev=0 --exact-match HEAD 2>/dev/null || echo "") > GIT_COMMIT_TAG
-      rm -rf .git
     '';
   };
 
@@ -197,10 +196,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postPatch = ''
-    substituteInPlace src/port/build.c.in \
-    --replace-fail "@CMAKE_PROJECT_GIT_BRANCH@" "$(cat GIT_BRANCH)" \
-    --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_HASH@" "$(cat GIT_COMMIT_HASH)" \
-    --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_TAG@" "$(cat GIT_COMMIT_TAG)"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "COMMAND git branch --show-current" "COMMAND cat GIT_BRANCH" \
+      --replace-fail "COMMAND git rev-parse HEAD" "COMMAND cat GIT_COMMIT_HASH" \
+      --replace-fail "COMMAND git describe --tags --abbrev=0 --exact-match HEAD" "COMMAND cat GIT_COMMIT_TAG"
 
     # We need to use GetAppDirectoryPath on nix or else it crashes
     substituteInPlace src/port/Game.cpp \
