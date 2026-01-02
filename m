From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] haskellPackages.scat: vendor patch from opened pr
Date: Fri, 02 Jan 2026 22:16:00 +0000
Message-ID: <476389.patch.2b17b2081a20@nixpkgs.nixlore.dev>
In-Reply-To: <476389@nixpkgs.nixlore.dev>
References: <476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476389/commits/2b17b2081a20c41eed43fe1c21530874bd3a234c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  5 +-
 .../scat-fix-build-in-stackage-lts-22.patch   | 56 +++++++++++++++++++
 2 files changed, 57 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/scat-fix-build-in-stackage-lts-22.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0fd91ad971b9..50fc79dcc066 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1555,10 +1555,7 @@ with haskellLib;
         hash = "sha256-FLr1KfBaSYzI6MiZIBY1CkgAb5sThvvgjrSAN8EV0h4=";
       })
       # Fix build with vector >= 0.13, mtl >= 2.3 (https://github.com/redelmann/scat/pull/8)
-      (fetchpatch {
-        url = "https://github.com/redelmann/scat/compare/e8e064f7e6a152fe25a6ccd743573a16974239d0..c6a3636548d628f32d8edc73a333188ce24141a7.patch";
-        hash = "sha256-BU4MUn/TnZHpZBlX1vDHE7QZva5yhlLTb8zwpx7UScI";
-      })
+      ./patches/scat-fix-build-in-stackage-lts-22.patch
     ];
   }) super.scat;
 
diff --git a/pkgs/development/haskell-modules/patches/scat-fix-build-in-stackage-lts-22.patch b/pkgs/development/haskell-modules/patches/scat-fix-build-in-stackage-lts-22.patch
new file mode 100644
index 000000000000..f0725ff063b3
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/scat-fix-build-in-stackage-lts-22.patch
@@ -0,0 +1,56 @@
+From e21cc9c17b5b605b5bc0aacad66d44bbe0beb8c4 Mon Sep 17 00:00:00 2001
+From: rnhmjoj <rnhmjoj@inventati.org>
+Date: Sat, 9 Dec 2023 14:56:21 +0100
+Subject: [PATCH 1/2] update vector version
+
+---
+ scat.cabal | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/scat.cabal b/scat.cabal
+index 0e94fe6..b4e5f18 100644
+--- a/scat.cabal
++++ b/scat.cabal
+@@ -72,7 +72,7 @@ executable scat
+                      , bytestring
+                      , optparse-applicative >= 0.5
+                      , mtl
+-                     , vector == 0.12.*
++                     , vector == 0.13.*
+                      , ansi-terminal >= 0.6.1
+ 
+ test-suite scat-tests
+@@ -84,5 +84,5 @@ test-suite scat-tests
+                      , bytestring
+                      , optparse-applicative >= 0.5
+                      , mtl
+-                     , vector == 0.12.*
++                     , vector == 0.13.*
+                      , ansi-terminal >= 0.6.1
+
+From c6a3636548d628f32d8edc73a333188ce24141a7 Mon Sep 17 00:00:00 2001
+From: rnhmjoj <rnhmjoj@inventati.org>
+Date: Wed, 5 Jun 2024 12:20:03 +0200
+Subject: [PATCH 2/2] =?UTF-8?q?Fix=20build=20on=20mtl=20=E2=89=A5=202.3?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+mtl stopped (re)exporting some functions, causing a build error.
+---
+ src/Main.hs | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/Main.hs b/src/Main.hs
+index 49837ba..7f0236e 100644
+--- a/src/Main.hs
++++ b/src/Main.hs
+@@ -9,6 +9,7 @@ import System.IO
+ import System.Exit
+ import System.Console.ANSI
+ import Control.Exception
++import Control.Monad (when, unless)
+ import Control.Monad.Reader
+ 
+ import Scat
+
