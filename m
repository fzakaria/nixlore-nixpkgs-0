From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: install shell completion for nushell
Date: Sun, 01 Mar 2026 13:12:52 +0000
Message-ID: <495514.patch.93460d7c3af9@nixpkgs.nixlore.dev>
In-Reply-To: <495514@nixpkgs.nixlore.dev>
References: <495514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495514/commits/93460d7c3af905d8a61ed0d2f631a586bbb1a0ea
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index f90d0201e766..8e6a2e0ecfd1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -177,13 +177,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd tree-sitter \
       --bash <("$out/bin/tree-sitter" complete --shell bash) \
       --zsh <("$out/bin/tree-sitter" complete --shell zsh) \
-      --fish <("$out/bin/tree-sitter" complete --shell fish)
+      --fish <("$out/bin/tree-sitter" complete --shell fish) \
+      --nushell <("$out/bin/tree-sitter" complete --shell nushell)
   ''
   + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tree-sitter \
       --bash "${buildPackages.tree-sitter}"/share/bash-completion/completions/*.bash \
       --zsh "${buildPackages.tree-sitter}"/share/zsh/site-functions/* \
-      --fish "${buildPackages.tree-sitter}"/share/fish/*/*
+      --fish "${buildPackages.tree-sitter}"/share/fish/*/* \
+      --nushell "${buildPackages.tree-sitter}/share/nushell/vendor/autoload/*.nu"
   '';
 
   # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
