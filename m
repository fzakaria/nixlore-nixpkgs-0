From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacs: eval emacsPackages in CI without building them on hydra
Date: Thu, 30 Jul 2026 01:54:38 +0000
Message-ID: <547277.patch.17a328e6637f@nixpkgs.nixlore.dev>
In-Reply-To: <547277@nixpkgs.nixlore.dev>
References: <547277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547277/commits/17a328e6637fbaa7e76a33228b4167c6b24962bf
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, to avoid building emacsPackages on hydra while making them
available for search[1], we chose to only eval them for search.  As a
result, they were not evaluated in CI, which caused a few issues such
as meta.maintainers of them not being requested for review by CI.  In
addition, running nixpkgs-review against Emacs lisp package PR needs
special care, such as passing --additional-package flag.  Even with
that, nixpkgs-review cannot build reverse dependencies.

This patch uses an alternative way by setting their
meta.hydraPlatforms to [ ].  Now, we have full nixpkgs-review support.
(Hopefully, we also get better CI support.)

[1]: such as https://search.nixos.org
---
 pkgs/applications/editors/emacs/build-support/generic.nix | 3 +++
 pkgs/top-level/all-packages.nix                           | 8 +++-----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index d0124876c6b2..91937b5d11c2 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -69,6 +69,9 @@ lib.extendMkDerivation {
       meta = {
         broken = false;
         platforms = emacs.meta.platforms;
+        # Do not build on hydra to avoid going through staging cycles.
+        # In the future, we may consider selectively building a few of them on hydra.
+        hydraPlatforms = [ ];
       }
       // optionalAttrs ((args.src.meta.homepage or "") != "") {
         homepage = args.src.meta.homepage;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da8b0621563c..ba8267ecbbb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8553,11 +8553,9 @@ with pkgs;
       pkgs' = pkgs; # default pkgs used for bootstrapping the emacs package set
     };
 
-  # We want emacsPackages to be visible in search but not be build on hydra
-  emacsPackages = recurseIntoAttrsWith {
-    hydra = false;
-    eval = false;
-  } emacs.pkgs;
+  # We want emacsPackages to be visible in search.
+  # They are not built on hydra because we set their meta.hydraPlatforms to [ ].
+  emacsPackages = recurseIntoAttrs emacs.pkgs;
 
   espeak = espeak-ng;
 
