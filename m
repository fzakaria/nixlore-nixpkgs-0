From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] umami: refer to prisma, prisma-engines and geocities via finalAttrs
Date: Mon, 20 Apr 2026 14:05:25 +0000
Message-ID: <511745.patch.1c055c3076f1@nixpkgs.nixlore.dev>
In-Reply-To: <511745@nixpkgs.nixlore.dev>
References: <511745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511745/commits/1c055c3076f12c5dab2bd541bda8deab0e4a8a44
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5ee858018cfa1997d15927a6d670b31d68edcb0)
---
 pkgs/by-name/um/umami/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index f3eae890c435..db251288c089 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -112,8 +112,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   # Allow prisma-cli to find prisma-engines without having to download them
   # Only needed at build time for `prisma generate`.
-  env.PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines'}/lib/libquery_engine.node";
-  env.PRISMA_SCHEMA_ENGINE_BINARY = "${prisma-engines'}/bin/schema-engine";
+  env.PRISMA_QUERY_ENGINE_LIBRARY = "${finalAttrs.passthru.prisma-engines}/lib/libquery_engine.node";
+  env.PRISMA_SCHEMA_ENGINE_BINARY = "${finalAttrs.passthru.prisma-engines}/bin/schema-engine";
 
   buildPhase = ''
     runHook preBuild
@@ -145,7 +145,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -R public $out/public
     cp -R prisma $out/prisma
 
-    ln -s ${geocities} $out/geo
+    ln -s ${finalAttrs.passthru.geocities} $out/geo
 
     mkdir -p $out/bin
     # Run database migrations before starting umami.
@@ -161,7 +161,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         ]
       } \
       --chdir $out \
-      --run "${lib.getExe prisma'} migrate deploy" \
+      --run "${lib.getExe finalAttrs.passthru.prisma} migrate deploy" \
       --add-flags "$out/server.js"
 
     runHook postInstall
