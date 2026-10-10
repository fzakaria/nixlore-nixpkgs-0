From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: increase test timeout and use CI reporter for clearer logging
Date: Sat, 10 Oct 2026 13:42:44 +0000
Message-ID: <572494.patch.7828afbd247b@nixpkgs.nixlore.dev>
In-Reply-To: <572494@nixpkgs.nixlore.dev>
References: <572494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572494/commits/7828afbd247b1cb6dbad9cbad524d5ff1ce79ee4
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umami/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 9db82067154d..be03c39af023 100644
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
@@ -155,7 +157,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preCheck
 
     # Tests fail if NODE_ENV=production
-    NODE_ENV=development pnpm test
+    # Logging is much more readable when CI=1
+    NODE_ENV=development CI=1 pnpm test
 
     runHook postCheck
   '';
