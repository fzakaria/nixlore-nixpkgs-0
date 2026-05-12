From: "nescias" <nescias@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-chameleon-gnupg: install man pages and shell completions
Date: Tue, 12 May 2026 06:17:17 +0000
Message-ID: <519267.patch.91e1f89f4918@nixpkgs.nixlore.dev>
In-Reply-To: <519267@nixpkgs.nixlore.dev>
References: <519267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519267/commits/91e1f89f491858b80327de18d0c3d27e4134d598
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index f2bda78b6122..2da83ae10d6b 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -10,6 +10,7 @@
   gnupg,
   execline,
   gnused,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage rec {
     rustPlatform.bindgenHook
     pkg-config
     makeWrapper
+    installShellFiles
   ];
 
   buildInputs = [
@@ -37,6 +39,8 @@ rustPlatform.buildRustPackage rec {
     sqlite
   ];
 
+  env.ASSET_OUT_DIR = "target";
+
   postInstall = ''
     # Wrap to find gpg-agent from GnuPG.
     makeWrapper $out/bin/gpg-sq $out/bin/gpg \
@@ -55,6 +59,12 @@ rustPlatform.buildRustPackage rec {
     chmod +x $out/bin/gpgconf
     ln -s gpg $out/bin/gpg2
     ln -s ${lib.getExe' gnupg "gpg"} $out/bin/gpg-g10code
+
+    installManPage ${env.ASSET_OUT_DIR}/man-pages/*.1
+    installShellCompletion --cmd gpg-sq \
+      --bash ${env.ASSET_OUT_DIR}/shell-completions/gpg-sq.bash \
+      --zsh ${env.ASSET_OUT_DIR}/shell-completions/_gpg-sq \
+      --fish ${env.ASSET_OUT_DIR}/shell-completions/gpg-sq.fish
   '';
 
   # gpgconf: error creating socket directory
