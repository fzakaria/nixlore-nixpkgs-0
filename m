From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] umami: use pnpm build and ignore unneeded steps
Date: Mon, 20 Apr 2026 14:05:27 +0000
Message-ID: <511745.patch.deede64fb1b8@nixpkgs.nixlore.dev>
In-Reply-To: <511745@nixpkgs.nixlore.dev>
References: <511745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511745/commits/deede64fb1b8a4eeeb062b66a5c91e3bc2da8679
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45ff8698441f6f1111d539f6ff17f7a30d9c742a)
---
 pkgs/by-name/um/umami/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 0f3e55b27ef0..058505f9846e 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -121,6 +121,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   # Needs to be non-empty during build
   env.DATABASE_URL = "postgresql://";
+  # No DB is available during build
+  env.SKIP_DB_CHECK = "1";
+
+  # Geocities is handled manually
+  env.SKIP_BUILD_GEO = "1";
 
   # Allow prisma-cli to find prisma-engines without having to download them
   # Only needed at build time for `prisma generate`.
@@ -130,10 +135,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    pnpm build-db-client # prisma generate
-
-    pnpm build-tracker
-    pnpm build-app
+    pnpm build
 
     runHook postBuild
   '';
@@ -161,8 +163,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --replace-fail "import 'dotenv/config';" "" \
       --replace-fail "from 'prisma/config';" "from '${finalAttrs.passthru.prisma}/lib/prisma/packages/config';"
 
-    ln -s ${finalAttrs.passthru.geocities} $out/geo
-
     mkdir -p $out/bin
     # Run database migrations before starting umami.
     # Add openssl to PATH since it is required for prisma to make SSL connections.
@@ -170,6 +170,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper ${nodejs}/bin/node $out/bin/umami-server  \
       --set NODE_ENV production \
       --set NEXT_TELEMETRY_DISABLED 1 \
+      --set GEOLITE_DB_PATH ${lib.escapeShellArg "${finalAttrs.passthru.geocities}/GeoLite2-City.mmdb"} \
       --prefix PATH : ${
         lib.makeBinPath [
           openssl
