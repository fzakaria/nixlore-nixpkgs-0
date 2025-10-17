From: "Marien Zwart" <marienz@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.bpr: fix future preBuild
Date: Fri, 17 Oct 2025 10:49:40 +0000
Message-ID: <452898.patch.0bd2e2737cc9@nixpkgs.nixlore.dev>
In-Reply-To: <452898@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898/commits/0bd2e2737cc9381cb83b273415e531c8cdc29981
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We conditionally set `preBuild` depending on version. For a new enough
version of the `bpr` package, we would set `preBuild` to the
`previousAttrs` attrset.

This looks like a copy/paste error, so fix it.

This code is currently not reachable: it would need a newer version of
`bpr`, which has had no changes upstream for several years.
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 246786989209..982ff9759066 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -897,7 +897,7 @@ let
                     rm --verbose --force test-bpr.el
                   ''
                 else
-                  previousAttrs;
+                  previousAttrs.preBuild or "";
             }
           );
 
