From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] umami: Migrate to pnpmBuildHook
Date: Wed, 04 Feb 2026 21:14:01 +0000
Message-ID: <487046.patch.9aa49bff4665@nixpkgs.nixlore.dev>
In-Reply-To: <487046@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046/commits/9aa49bff4665f49cc32cb2f320f77a64a54b604d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umami/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index d5a95c25f349..2ebc6b7a3550 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -9,6 +9,7 @@
   nodejs,
   fetchPnpmDeps,
   pnpmConfigHook,
+  pnpmBuildHook,
   pnpm_10,
   prisma_7,
   prisma-engines_7,
@@ -83,6 +84,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper
     nodejs
     pnpmConfigHook
+    pnpmBuildHook
     pnpm
   ];
 
@@ -135,14 +137,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   env.PRISMA_QUERY_ENGINE_LIBRARY = "${finalAttrs.passthru.prisma-engines}/lib/libquery_engine.node";
   env.PRISMA_SCHEMA_ENGINE_BINARY = "${finalAttrs.passthru.prisma-engines}/bin/schema-engine";
 
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm build
-
-    runHook postBuild
-  '';
-
   checkPhase = ''
     runHook preCheck
 
