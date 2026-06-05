From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steelix: follow helix for default runtime dir
Date: Fri, 05 Jun 2026 07:16:25 +0000
Message-ID: <528243.patch.a6762cc8d4dc@nixpkgs.nixlore.dev>
In-Reply-To: <528243@nixpkgs.nixlore.dev>
References: <528243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528243/commits/a6762cc8d4dcb7af0f4c60284e177aa8ab7e6e83
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index fdaf8740516f..a3154d35c641 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -3,10 +3,10 @@
   helix,
   installShellFiles,
   lib,
+  runCommand,
   rustPlatform,
   makeBinaryWrapper,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "steelix";
   version = "0-unstable-2026-05-21";
@@ -34,7 +34,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
-    HELIX_DEFAULT_RUNTIME = helix.runtime;
+    HELIX_DEFAULT_RUNTIME = runCommand "steelix-default-runtime" { } ''
+      cp -r --no-preserve=mode ${finalAttrs.src}/runtime $out
+      rm -rf $out/grammars $out/queries
+    '';
   };
 
   postInstall = ''
