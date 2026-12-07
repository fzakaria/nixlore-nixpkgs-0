From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prisma_7: use nodejs_26
Date: Mon, 07 Dec 2026 10:27:02 +0000
Message-ID: <598696.patch.9b9591f91fd2@nixpkgs.nixlore.dev>
In-Reply-To: <598696@nixpkgs.nixlore.dev>
References: <598696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598696/commits/9b9591f91fd2390359c259b65336ed24e3bef91a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prisma 7.10.1 declares engines.node as "^20.19 || ^22.12 || >=24.0", so
pin the newer runtime explicitly.

Assisted-by: OpenCode (MiniMax M4)
---
 pkgs/by-name/pr/prisma_7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prisma_7/package.nix b/pkgs/by-name/pr/prisma_7/package.nix
index 87d9c6ba4e90..4b85e311234a 100644
--- a/pkgs/by-name/pr/prisma_7/package.nix
+++ b/pkgs/by-name/pr/prisma_7/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   stdenv,
-  nodejs,
+  nodejs_26,
   pnpm_11,
   prisma-engines_7,
   jq,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    nodejs
+    nodejs_26
     pnpmConfigHook
     jq
     makeWrapper
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Remove dangling symlinks to packages we didn't copy to $out
     find $out/lib/prisma/node_modules/.pnpm/node_modules -type l -exec test ! -e {} \; -delete
 
-    makeWrapper "${lib.getExe nodejs}" "$out/bin/prisma" \
+    makeWrapper "${lib.getExe nodejs_26}" "$out/bin/prisma" \
       --add-flags "$out/lib/prisma/packages/cli/build/index.js" \
       --set PRISMA_SCHEMA_ENGINE_BINARY ${prisma-engines_7}/bin/schema-engine
 
