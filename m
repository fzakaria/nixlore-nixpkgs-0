From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] haskellPackages.gi-g*k_4: remove aliases
Date: Mon, 28 Jul 2025 23:02:14 +0000
Message-ID: <429212.patch.07163d94d07f@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/07163d94d07fdb48dd275f5c2846a18c534549e2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are now using gi-gtk == 4.0.12 and gi-gdk == 4.0.10 by default, so
these aliases are no longer necessary. This just leaves an intriguing
duplication with gi-gtk4 and gi-gdk4, but that's something for upstream
to figure out…
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 pkgs/development/haskell-modules/configuration-nix.nix    | 4 ++--
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2f7523de8941..adbd74379c12 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2122,10 +2122,6 @@ with haskellLib;
   );
   gi-gtk-declarative-app-simple = doJailbreak super.gi-gtk-declarative-app-simple;
 
-  # FIXME: These should be removed as gi-gtk4/gi-gdk4 become the standard
-  gi-gtk_4 = self.gi-gtk_4_0_12;
-  gi-gdk_4 = self.gi-gdk_4_0_10;
-
   # 2023-04-09: haskell-ci needs Cabal-syntax 3.10
   # 2024-03-21: pins specific version of ShellCheck
   # 2025-03-10: jailbreak, https://github.com/haskell-CI/haskell-ci/issues/771
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 2f87d58f59cb..d4dac2da4e8d 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1688,8 +1688,8 @@ builtins.intersectAttrs super {
     gi-javascriptcore4
     gi-javascriptcore6
     gi-webkit2webextension
-    gi-gtk_4_0_12
-    gi-gdk_4_0_10
+    gi-gtk
+    gi-gdk
     gi-gdk4
     gi-gdkx114
     gi-gtk4
