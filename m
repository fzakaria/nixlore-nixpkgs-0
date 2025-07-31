From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] haskell.packages.*.cabal-install: rebase patch lifting unix bound
Date: Thu, 31 Jul 2025 10:48:18 +0000
Message-ID: <429810.patch.5fa8956b9601@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/5fa8956b96019c043c6ef8876d1372481a13a362
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/nixos/nixpkgs/commit/43ff75c408b7b for
background.
---
 .../haskell-modules/configuration-common.nix          |  3 +--
 .../cabal-install-3.14.1.1-lift-unix-bound.patch      | 11 -----------
 .../patches/cabal-install-3.16-lift-unix-bound.patch  | 11 +++++++++++
 3 files changed, 12 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/patches/cabal-install-3.14.1.1-lift-unix-bound.patch
 create mode 100644 pkgs/development/haskell-modules/patches/cabal-install-3.16-lift-unix-bound.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2525abc503dc..bd4769b9b218 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -158,8 +158,7 @@ with haskellLib;
                       ]
                     )
                     [
-                      # TODO(@sternenseemann): update patch
-                      ./patches/cabal-install-3.14.1.1-lift-unix-bound.patch
+                      ./patches/cabal-install-3.16-lift-unix-bound.patch
                     ];
             }
             // lib.optionalAttrs (pkgs.stdenv.hostPlatform.isDarwin && pkgs.stdenv.hostPlatform.isAarch64) {
diff --git a/pkgs/development/haskell-modules/patches/cabal-install-3.14.1.1-lift-unix-bound.patch b/pkgs/development/haskell-modules/patches/cabal-install-3.14.1.1-lift-unix-bound.patch
deleted file mode 100644
index ff9f1f427fac..000000000000
--- a/pkgs/development/haskell-modules/patches/cabal-install-3.14.1.1-lift-unix-bound.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/cabal-install.cabal
-+++ b/cabal-install.cabal
-@@ -261,7 +261,7 @@
-       -- newer directory for symlinks
-       build-depends: Win32 >= 2.8 && < 3, directory >=1.3.1.0
-     else
--      build-depends: unix >= 2.5 && < 2.8 || >= 2.8.6.0 && < 2.9
-+      build-depends: unix >= 2.5 && < 2.9
- 
-     if flag(lukko)
-       build-depends: lukko >= 0.1 && <0.2
diff --git a/pkgs/development/haskell-modules/patches/cabal-install-3.16-lift-unix-bound.patch b/pkgs/development/haskell-modules/patches/cabal-install-3.16-lift-unix-bound.patch
new file mode 100644
index 000000000000..b4d7c553baff
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/cabal-install-3.16-lift-unix-bound.patch
@@ -0,0 +1,11 @@
+--- a/cabal-install.cabal
++++ b/cabal-install.cabal
+@@ -275,7 +275,7 @@
+         , directory >=1.3.1.0
+     else
+       build-depends:
+-        , unix >= 2.5 && < 2.8 || >= 2.8.6.0 && < 2.9
++        , unix >= 2.5 && < 2.9
+ 
+     if flag(lukko)
+       build-depends:
