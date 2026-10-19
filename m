From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] tree-sitter: install nushell completions
Date: Mon, 19 Oct 2026 09:58:48 +0000
Message-ID: <575942.patch.d71295a975ef@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/d71295a975ef124ead570898015e96ae80b05ea2
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/tr/tree-sitter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 9f37aec7c971..6d920ca2e3c2 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -279,12 +279,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd tree-sitter \
       --bash <("$out/bin/tree-sitter" complete --shell bash) \
       --zsh <("$out/bin/tree-sitter" complete --shell zsh) \
+      --nushell <("$out/bin/tree-sitter" complete --shell nushell) \
       --fish <("$out/bin/tree-sitter" complete --shell fish)
   ''
   + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tree-sitter \
       --bash "${buildPackages.tree-sitter}"/share/bash-completion/completions/*.bash \
       --zsh "${buildPackages.tree-sitter}"/share/zsh/site-functions/* \
+      --nushell "${buildPackages.tree-sitter}"/share/nushell/vendor/autoload/* \
       --fish "${buildPackages.tree-sitter}"/share/fish/*/*
   '';
 
