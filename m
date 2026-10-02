From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] umami: increase test timeout and use CI reporter for clearer logging
Date: Fri, 02 Oct 2026 21:00:50 +0000
Message-ID: <569579.patch.e19739ffd19e@nixpkgs.nixlore.dev>
In-Reply-To: <569579@nixpkgs.nixlore.dev>
References: <569579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569579/commits/e19739ffd19ed9eb607228277f5a31d94e29a7ad
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7828afbd247b1cb6dbad9cbad524d5ff1ce79ee4)
---
 pkgs/by-name/um/umami/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index a34e6f8a8812..a51239626c8d 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -114,8 +114,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp "${inter}/share/fonts/truetype/InterVariable.ttf" src/app/Inter.ttf
 
     # Biome executable needs to be patched to run, but we don't need to format code anyway, so just skip it.
+    # Also, increase test timeout as some tests may take longer on resource-constrained machines.
     substituteInPlace ./package.json \
-      --replace-fail ' && biome format --write src/tracker/index.d.ts' '''
+      --replace-fail ' && biome format --write src/tracker/index.d.ts' ''' \
+      --replace-fail '"vitest run"' '"vitest run --test-timeout=10000"'
     substituteInPlace ./scripts/generate-api-client.ts \
       --replace-fail 'await format(written);' ""
   '';
@@ -163,7 +165,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preCheck
 
     # Tests fail if NODE_ENV=production
-    NODE_ENV=development pnpm test
+    # Logging is much more readable when CI=1
+    NODE_ENV=development CI=1 pnpm test
 
     runHook postCheck
   '';
