From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] emacsPackages.ws-butler: remove unneeded src override
Date: Tue, 20 Jan 2026 10:26:18 +0000
Message-ID: <481909.patch.5a6a52729959@nixpkgs.nixlore.dev>
In-Reply-To: <481909@nixpkgs.nixlore.dev>
References: <481909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481909/commits/5a6a5272995951c00cde10077be9aacc098e9b09
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index fa3a883bcf16..1c1488350a68 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1752,13 +1752,6 @@ let
 
           workgroups2 = ignoreCompilationError super.workgroups2; # elisp error
 
-          ws-butler = super.ws-butler.overrideAttrs (old: {
-            # TODO: Remove override when URL was updated in MELPA.
-            src = old.src.override {
-              url = "https://https.git.savannah.gnu.org/git/elpa/nongnu.git";
-            };
-          });
-
           # https://github.com/nicklanasa/xcode-mode/issues/28
           xcode-mode = addPackageRequires super.xcode-mode [ self.hydra ];
 
