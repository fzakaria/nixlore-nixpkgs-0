From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] umami: refer to prisma, prisma-engines and geocities via finalAttrs
Date: Fri, 17 Apr 2026 14:39:08 +0000
Message-ID: <510928.patch.b5ee858018cf@nixpkgs.nixlore.dev>
In-Reply-To: <510928@nixpkgs.nixlore.dev>
References: <510928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510928/commits/b5ee858018cfa1997d15927a6d670b31d68edcb0
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umami/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 07a259104866..5de7e752d4d0 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -113,8 +113,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   # Allow prisma-cli to find prisma-engines without having to download them
   # Only needed at build time for `prisma generate`.
-  env.PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines'}/lib/libquery_engine.node";
-  env.PRISMA_SCHEMA_ENGINE_BINARY = "${prisma-engines'}/bin/schema-engine";
+  env.PRISMA_QUERY_ENGINE_LIBRARY = "${finalAttrs.passthru.prisma-engines}/lib/libquery_engine.node";
+  env.PRISMA_SCHEMA_ENGINE_BINARY = "${finalAttrs.passthru.prisma-engines}/bin/schema-engine";
 
   buildPhase = ''
     runHook preBuild
@@ -146,7 +146,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -R public $out/public
     cp -R prisma $out/prisma
 
-    ln -s ${geocities} $out/geo
+    ln -s ${finalAttrs.passthru.geocities} $out/geo
 
     mkdir -p $out/bin
     # Run database migrations before starting umami.
@@ -162,7 +162,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         ]
       } \
       --chdir $out \
-      --run "${lib.getExe prisma'} migrate deploy" \
+      --run "${lib.getExe finalAttrs.passthru.prisma} migrate deploy" \
       --add-flags "$out/server.js"
 
     runHook postInstall
