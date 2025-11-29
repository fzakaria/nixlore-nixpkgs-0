From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] emacsPackages.ws-butler: work around build failure[1]
Date: Sat, 29 Nov 2025 21:42:48 +0000
Message-ID: <466392.patch.9a85bdcf5354@nixpkgs.nixlore.dev>
In-Reply-To: <466392@nixpkgs.nixlore.dev>
References: <466392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466392/commits/9a85bdcf5354bfa71d3509d6b66d23ef17d4b0ad
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[1]: https://github.com/NixOS/nixpkgs/issues/436534
---
 .../editors/emacs/elisp-packages/melpa-packages.nix       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 8391618dc1e5..f89d42c2264f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1761,6 +1761,14 @@ let
 
           workgroups2 = ignoreCompilationError super.workgroups2; # elisp error
 
+          ws-butler = super.ws-butler.overrideAttrs (old: {
+            # work around https://github.com/NixOS/nixpkgs/issues/436534
+            src = pkgs.fetchFromSavannah {
+              repo = "emacs/nongnu";
+              inherit (old.src) rev outputHash outputHashAlgo;
+            };
+          });
+
           # https://github.com/nicklanasa/xcode-mode/issues/28
           xcode-mode = addPackageRequires super.xcode-mode [ self.hydra ];
 
