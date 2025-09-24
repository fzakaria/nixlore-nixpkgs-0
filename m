From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] emacsPackages.cask: improve patch substitution
Date: Wed, 24 Sep 2025 00:57:44 +0000
Message-ID: <445674.patch.be406552d6d4@nixpkgs.nixlore.dev>
In-Reply-To: <445674@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674/commits/be406552d6d46b5619eefe6f006b3647747e1a3c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use --replace-fail to fail fast
- use shell variable melpaVersion to avoid a string interperation
- use shell variable ename to be consistent with other code and to
  avoid hardcoding
---
 .../emacs/elisp-packages/manual-packages/cask/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
index 5cc1b63a38ba..27a93c3fb898 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
@@ -74,10 +74,10 @@ melpaBuild (
       shut-up
     ];
 
-    # use melpaVersion so that it works for unstable releases too
     postPatch = ''
-      lispdir=$out/share/emacs/site-lisp/elpa/cask-${finalAttrs.melpaVersion} \
-        substituteAllInPlace bin/cask
+      # use melpaVersion so that it works for unstable releases too
+      substituteInPlace bin/cask \
+        --replace-fail @lispdir@ $out/share/emacs/site-lisp/elpa/$ename-$melpaVersion
     '';
 
     postInstall = ''
