From: "Marien Zwart" <marienz@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-treesit-grammars: exclude broken grammars
Date: Sat, 20 Dec 2025 04:46:32 +0000
Message-ID: <472609.patch.6d5de68fcbd0@nixpkgs.nixlore.dev>
In-Reply-To: <472609@nixpkgs.nixlore.dev>
References: <472609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472609/commits/6d5de68fcbd0861aa1970c7307f8a7f502060638
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 9bfc2e203bf0b72c5c52f70c1261c36b86d73eb1 marked the
tree-sitter-razor grammar as broken. This breaks building
emacsPackages.treesit-grammars.with-all-grammars as it pulls in that
broken grammar.

Excluding broken grammars from with-all-grammars seems more useful than
forcing its users to work around this (by either accepting the broken
grammar or manually excluding it using treesit-grammars.with-grammars).
---
 .../elisp-packages/manual-packages/treesit-grammars/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
index d38046fe571a..3b349ed571e7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
@@ -20,5 +20,5 @@ in
 {
   inherit with-grammars;
 
-  with-all-grammars = with-grammars builtins.attrValues;
+  with-all-grammars = with-grammars (ps: lib.filter (p: !p.meta.broken) (lib.attrValues ps));
 }
