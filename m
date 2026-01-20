From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] emacsPackages.auto-virtualenv: remove unneeded patches
Date: Tue, 20 Jan 2026 10:26:17 +0000
Message-ID: <481909.patch.8c80414cb7e6@nixpkgs.nixlore.dev>
In-Reply-To: <481909@nixpkgs.nixlore.dev>
References: <481909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481909/commits/8c80414cb7e697de5bebd48c8be51a28ce06b771
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix  | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index cd06872a5d1b..fa3a883bcf16 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -858,18 +858,6 @@ let
 
           auto-indent-mode = ignoreCompilationError super.auto-indent-mode; # elisp error
 
-          auto-virtualenv = super.auto-virtualenv.overrideAttrs (
-            finalAttrs: previousAttrs: {
-              patches = previousAttrs.patches or [ ] ++ [
-                (pkgs.fetchpatch {
-                  name = "do-not-error-if-the-optional-projectile-is-not-available.patch";
-                  url = "https://github.com/marcwebbie/auto-virtualenv/pull/14/commits/9a068974a4e12958200c12c6a23372fa736523c1.patch";
-                  hash = "sha256-bqrroFf5AD5SHx6uzBFdVwTv3SbFiO39T+0x03Ves/k=";
-                })
-              ];
-            }
-          );
-
           aws-ec2 = ignoreCompilationError super.aws-ec2; # elisp error
 
           badger-theme = ignoreCompilationError super.badger-theme; # elisp error
