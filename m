From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mystmd: 1.9.1 -> 1.12.0
Date: Mon, 09 Nov 2026 07:13:49 +0000
Message-ID: <585288.patch.e199cff0e4aa@nixpkgs.nixlore.dev>
In-Reply-To: <585288@nixpkgs.nixlore.dev>
References: <585288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585288/commits/e199cff0e4aa051ff88a7c8e16aa3a2eb94fd3ca
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyter-book/mystmd/releases/tag/mystmd%401.12.0

Upstream's bunfig.toml now selects bun's isolated linker, which puts each
workspace's dependencies in packages/*/node_modules. The node_modules
derivation only copies the root node_modules, so install with
--linker=hoisted to keep the previous layout.

The new docs workspace leaves a dangling node_modules/mystmd-docs link
after pruning; remove it.
---
 pkgs/by-name/my/mystmd/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
index eadcdc072006..a0b91fd214ee 100644
--- a/pkgs/by-name/my/mystmd/package.nix
+++ b/pkgs/by-name/my/mystmd/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mystmd";
-  version = "1.9.1";
+  version = "1.12.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jupyter-book";
     repo = "mystmd";
     tag = "mystmd@${finalAttrs.version}";
-    hash = "sha256-SopL2yIFWWCMm7afjkMrG4Z7Ohxxb5gfCrKNRX5tyo8=";
+    hash = "sha256-iIBjXkObnZ8N6U2QF2jr/ctPxTud1gjxL3I1B6MDEWU=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -41,7 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     buildPhase = ''
       runHook preBuild
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-      bun install --no-progress --frozen-lockfile --no-cache
+      # only the root node_modules is copied out; upstream defaults to isolated
+      bun install --no-progress --frozen-lockfile --no-cache --linker=hoisted
 
       runHook postBuild
     '';
@@ -57,9 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     outputHash =
       {
-        x86_64-linux = "sha256-4EQkvsoji9M4VCrdwyHm+ncd4XFjgAf34Kt+YeM3qjs=";
-        aarch64-linux = "sha256-xm4T1BL3AyRsYOERz4LhG4ZJQkSMzspoA+l60OND3E0=";
-        aarch64-darwin = "sha256-ZUx+jF7IcEbUCnUUeW0uOFgEpO9UIJpP3/VpUJ5ulAM=";
+        x86_64-linux = "sha256-mUJZDaFKPTci/Wq3lnXrh3tzfjpsybW/EyRVmftV0HE=";
+        aarch64-linux = "sha256-W/wTX4Yp4a+qnlZfb3Z7UnuXa2BgjcNp/WmI6TSiY5c=";
+        aarch64-darwin = "sha256-RqBSDEnA4M6KFfQXIv6QnrW+TFcEMW00AWQ9XgdnkCc=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
 
@@ -92,6 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     chmod -R +w ./node_modules
     bun prune --production
+    # link to the docs workspace, which isn't installed
+    rm node_modules/mystmd-docs
     mkdir -p $out/lib
     cp -r node_modules $out/lib/
     cp -r packages $out/lib/
