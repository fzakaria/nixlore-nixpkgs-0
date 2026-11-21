From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factoriolab: unbreak on darwin
Date: Sat, 21 Nov 2026 17:36:05 +0000
Message-ID: <591386.patch.eff93de53573@nixpkgs.nixlore.dev>
In-Reply-To: <591386@nixpkgs.nixlore.dev>
References: <591386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591386/commits/eff93de5357306e70cd35db5fecdf96b7968711f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fa/factoriolab/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
index 46f7d6815e40..30fad3aafff0 100644
--- a/pkgs/by-name/fa/factoriolab/package.nix
+++ b/pkgs/by-name/fa/factoriolab/package.nix
@@ -6,7 +6,6 @@
   jq,
   makeWrapper,
   nix-update-script,
-  stdenv, # for meta.broken
 }:
 buildNpmPackage rec {
   pname = "factoriolab";
@@ -54,8 +53,6 @@ buildNpmPackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/factoriolab/factoriolab";
     changelog = "https://github.com/factoriolab/factoriolab/releases/tag/v${version}";
     description = "Angular-based calculator for factory games like Factorio and Dyson Sphere Program";
