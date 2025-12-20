From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm.fetchDeps: fix overriding pnpm version for backwards compatibility
Date: Sat, 20 Dec 2025 11:29:05 +0000
Message-ID: <472678.patch.95d346936db5@nixpkgs.nixlore.dev>
In-Reply-To: <472678@nixpkgs.nixlore.dev>
References: <472678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472678/commits/95d346936db51a85fa28ea9319a7cf58825389ad
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 65e7bdea95a0a6dacab7511ce6890a56089a8949)
---
 pkgs/development/tools/pnpm/generic.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 5d7c7be33574..39417c9bb00a 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -77,10 +77,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     {
       fetchDeps =
         { ... }@args:
-        fetchPnpmDeps args
-        // {
-          pnpm = pnpm';
-        };
+        fetchPnpmDeps (
+          args
+          // {
+            pnpm = pnpm';
+          }
+        );
       configHook = pnpmConfigHook.overrideAttrs (prevAttrs: {
         propagatedBuildInputs = prevAttrs.propagatedBuildInputs or [ ] ++ [
           pnpm'
