From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] diff2html-cli: add updateScript
Date: Mon, 24 Nov 2025 23:39:17 +0000
Message-ID: <464747.patch.cd69ce1c8c90@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/cd69ce1c8c9024246aeb84c1cff830bb34d4d466
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diff2html-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/diff2html-cli/package.nix b/pkgs/by-name/di/diff2html-cli/package.nix
index f978092e7352..a26764053efb 100644
--- a/pkgs/by-name/di/diff2html-cli/package.nix
+++ b/pkgs/by-name/di/diff2html-cli/package.nix
@@ -7,6 +7,7 @@
   yarnBuildHook,
   yarnInstallHook,
   nodejs,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Generate pretty HTML diffs from unified and git diff output in your terminal";
     homepage = "https://diff2html.xyz#cli";
