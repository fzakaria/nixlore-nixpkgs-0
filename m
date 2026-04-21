From: "Asherah Connor" <aconnor@gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-duo: fix build
Date: Tue, 21 Apr 2026 07:01:56 +0000
Message-ID: <512001.patch.4688e7277b3f@nixpkgs.nixlore.dev>
In-Reply-To: <512001@nixpkgs.nixlore.dev>
References: <512001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512001/commits/4688e7277b3f8d5b5a1c1e237aeae803c68ce21a
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails to build on Linux and is marked as broken on Darwin; now
builds on both.
---
 pkgs/by-name/gi/gitlab-duo/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
index e20b66d39fa9..2c013880ec4e 100644
--- a/pkgs/by-name/gi/gitlab-duo/package.nix
+++ b/pkgs/by-name/gi/gitlab-duo/package.nix
@@ -30,9 +30,19 @@ buildNpmPackage (finalAttrs: {
     ./missing-hashes.patch
   ];
 
-  # PATCH: Only build for the current platform, not all targets
+  # PATCH:
+  # 1. Only build for the current platform, not all targets.
+  # 2. Compile from pre-bundled dist instead of raw source, to work around a Bun
+  #    bundler issue where re-bundling produces code in turn cannot be parsed:
+  #
+  #        SyntaxError: Cannot declare a function that shadows a let/const/class/function variable '_init'.
+  #              at <parse> (/$bunfs/root/duo-darwin-arm64:323006:1)
+  #              at native:11:43
   postPatch = ''
-    sed -i 's/SUPPORTED_TARGETS=".\+"/SUPPORTED_TARGETS="bun-$TARGET"/' packages/cli/scripts/compile_executables.sh
+    sed -i \
+      -e 's/SUPPORTED_TARGETS=".\+"/SUPPORTED_TARGETS="bun-$TARGET"/' \
+      -e 's|SOURCE_FILE="./src/index.tsx"|SOURCE_FILE="./dist/index.js"|' \
+      packages/cli/scripts/compile_executables.sh
   '';
 
   npmFlags = [ "--install-links" ];
@@ -69,7 +79,6 @@ buildNpmPackage (finalAttrs: {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     changelog = "https://gitlab.com/gitlab-org/editor-extensions/gitlab-lsp/-/blob/main/CHANGELOG.md";
     description = "CLI for GitLab AI assistant";
     downloadPage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab-lsp";
