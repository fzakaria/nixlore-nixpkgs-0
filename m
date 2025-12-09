From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pnpm: add warning for deprecated fetcher and configHook attributes
Date: Tue, 09 Dec 2025 23:00:38 +0000
Message-ID: <469437.patch.e7dd455b9ded@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437/commits/e7dd455b9ded56d7ad97f523a7acfe4c88dbf5da
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecate package-level pnpm tooling in favor of top-level attributes.

This doesn't cause any rebuilds.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/tools/pnpm/generic.nix | 29 ++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 5d7c7be33574..35bf64af696e 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -76,16 +76,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     {
       fetchDeps =
-        { ... }@args:
-        fetchPnpmDeps args
-        // {
-          pnpm = pnpm';
-        };
-      configHook = pnpmConfigHook.overrideAttrs (prevAttrs: {
-        propagatedBuildInputs = prevAttrs.propagatedBuildInputs or [ ] ++ [
-          pnpm'
-        ];
-      });
+        lib.warn
+          "pnpm.fetchDeps: The package attribute is deprecated. Use the top-level fetchPnpmDeps attribute instead"
+          (
+            { ... }@args:
+            fetchPnpmDeps args
+            // {
+              pnpm = pnpm';
+            }
+          );
+      configHook =
+        lib.warn
+          "pnpm.configHook: The package attribue is deprecated. Use the top-level pnpmConfigHook attribute instead"
+          (
+            pnpmConfigHook.overrideAttrs (prevAttrs: {
+              propagatedBuildInputs = prevAttrs.propagatedBuildInputs or [ ] ++ [
+                pnpm'
+              ];
+            })
+          );
       inherit majorVersion;
 
       tests.version = lib.optionalAttrs withNode (
