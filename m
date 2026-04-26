From: "nescias" <nescias@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-git: avoid `rec` keyword
Date: Sun, 26 Apr 2026 11:24:13 +0000
Message-ID: <513676.patch.8bc34646a4e5@nixpkgs.nixlore.dev>
In-Reply-To: <513676@nixpkgs.nixlore.dev>
References: <513676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513676/commits/8bc34646a4e5f4b18140f3bb62439bc9d1919afc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://lists.sr.ht/~andir/nixpkgs-dev/<20260423184727.22846-1-nescias@posteo.de>
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/se/sequoia-git/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
index c28836c7c00b..a2f8d1d8b402 100644
--- a/pkgs/by-name/se/sequoia-git/package.nix
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -12,14 +12,14 @@
   libfaketime,
   ...
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (final: {
   pname = "sequoia-git";
   version = "0.6.0";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-git";
-    rev = "v${version}";
+    rev = "v${final.version}";
     hash = "sha256-1nSFzpz0Rl9uoE59teP3o7PduSmA20QEhe+fvTM6JGA=";
   };
 
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage rec {
   env.ASSET_OUT_DIR = "target";
 
   postInstall = ''
-    installManPage ${env.ASSET_OUT_DIR}/man-pages/*.1
-    installShellCompletion --bash ${env.ASSET_OUT_DIR}/shell-completions/${meta.mainProgram}.bash
-    installShellCompletion --zsh ${env.ASSET_OUT_DIR}/shell-completions/_${meta.mainProgram}
-    installShellCompletion --fish ${env.ASSET_OUT_DIR}/shell-completions/${meta.mainProgram}.fish
+    installManPage ${final.env.ASSET_OUT_DIR}/man-pages/*.1
+    installShellCompletion --bash ${final.env.ASSET_OUT_DIR}/shell-completions/${final.meta.mainProgram}.bash
+    installShellCompletion --zsh ${final.env.ASSET_OUT_DIR}/shell-completions/_${final.meta.mainProgram}
+    installShellCompletion --fish ${final.env.ASSET_OUT_DIR}/shell-completions/${final.meta.mainProgram}.fish
   '';
 
   meta = {
@@ -58,4 +58,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ lib.maintainers.matthiasbeyer ];
     mainProgram = "sq-git";
   };
-}
+})
