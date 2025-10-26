From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/34] emacsPackages.cask: builtins.concatLists map -> builtins.concatMap
Date: Sun, 26 Oct 2025 11:12:57 +0000
Message-ID: <455788.patch.1e0e7b5d7b4f@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/1e0e7b5d7b4f2c77c9a73447b3d242c6de3ce31d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/cask/package.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
index 68ed830b3eed..2d2fe9617316 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
@@ -22,7 +22,7 @@ let
     pkg:
     let
       direct = builtins.filter (x: x != null) (pkg.packageRequires or [ ]);
-      indirect = builtins.concatLists (map getAllDependenciesOfPkg direct);
+      indirect = builtins.concatMap getAllDependenciesOfPkg direct;
     in
     lib.unique (direct ++ indirect);
 in
