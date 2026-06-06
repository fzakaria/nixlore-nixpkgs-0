From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tsx: update to node 24
Date: Sat, 06 Jun 2026 17:21:48 +0000
Message-ID: <528875.patch.5fb00f682b1f@nixpkgs.nixlore.dev>
In-Reply-To: <528875@nixpkgs.nixlore.dev>
References: <528875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528875/commits/5fb00f682b1fcff99f07d73650c2d1e765f88ba1
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index 85295a274b58..e64ce421bc5a 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -5,12 +5,13 @@
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
-  nodejs-slim_22,
+  nodejs-slim_24,
   versionCheckHook,
   nix-update-script,
 }:
 let
-  pnpm' = pnpm_10.override { nodejs-slim = nodejs-slim_22; };
+  nodejs-slim = nodejs-slim_24;
+  pnpm' = pnpm_10.override { inherit nodejs-slim; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tsx";
@@ -35,13 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    nodejs-slim_22
+    nodejs-slim
     pnpmConfigHook
     pnpm'
   ];
 
   buildInputs = [
-    nodejs-slim_22
+    nodejs-slim
   ];
 
   patchPhase = ''
