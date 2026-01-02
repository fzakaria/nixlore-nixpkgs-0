From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] haskellPackages.tdlib: vendor patch from opened pr
Date: Fri, 02 Jan 2026 22:15:59 +0000
Message-ID: <476389.patch.04e73380470a@nixpkgs.nixlore.dev>
In-Reply-To: <476389@nixpkgs.nixlore.dev>
References: <476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476389/commits/04e73380470aa5956127b9dc53ed4755d4ba863f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  8 +--
 ...ependencies-and-fix-build-with-aeson.patch | 61 +++++++++++++++++++
 2 files changed, 64 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/tdlib-relax-dependencies-and-fix-build-with-aeson.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 07b6269bedf3..0fd91ad971b9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -983,11 +983,9 @@ with haskellLib;
 
   # Group of libraries by same upstream maintainer for interacting with
   # Telegram messenger. Bit-rotted a bit since 2020.
-  tdlib = appendPatch (fetchpatch {
-    # https://github.com/poscat0x04/tdlib/pull/3
-    url = "https://github.com/poscat0x04/tdlib/commit/8eb9ecbc98c65a715469fdb8b67793ab375eda31.patch";
-    hash = "sha256-vEI7fTsiafNGBBl4VUXVCClW6xKLi+iK53fjcubgkpc=";
-  }) (doJailbreak super.tdlib);
+  tdlib = appendPatch ./patches/tdlib-relax-dependencies-and-fix-build-with-aeson.patch (
+    doJailbreak super.tdlib
+  );
   tdlib-types = doJailbreak super.tdlib-types;
   tdlib-gen = doJailbreak super.tdlib-gen;
   # https://github.com/poscat0x04/language-tl/pull/1
diff --git a/pkgs/development/haskell-modules/patches/tdlib-relax-dependencies-and-fix-build-with-aeson.patch b/pkgs/development/haskell-modules/patches/tdlib-relax-dependencies-and-fix-build-with-aeson.patch
new file mode 100644
index 000000000000..33daf303c0c7
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/tdlib-relax-dependencies-and-fix-build-with-aeson.patch
@@ -0,0 +1,61 @@
+From fba4ef913ca01890b2c3daca414e7ec6473caf36 Mon Sep 17 00:00:00 2001
+From: Dmitry Bogatov <serenity@kaction.cc>
+Date: Sat, 18 Feb 2023 23:00:48 -0500
+Subject: [PATCH 1/2] Relax dependencies to build with recent polysemy and
+ aeson
+
+---
+ package.yaml | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/package.yaml b/package.yaml
+index 17008b5..c0374dd 100644
+--- a/package.yaml
++++ b/package.yaml
+@@ -23,12 +23,12 @@ dependencies:
+   - base >= 4.10 && < 5
+   - bytestring
+   - text
+-  - aeson >= 1.4.7 && < 1.6
++  - aeson >= 1.4.7
+   - containers ^>= 0.6.2.1
+   - unordered-containers ^>= 0.2.10.0
+   - stm ^>= 2.5.0.0
+-  - polysemy ^>= 1.3.0.0
+-  - polysemy-plugin ^>= 0.2.5.0
++  - polysemy >= 1.3.0.0
++  - polysemy-plugin >= 0.2.5.0
+   - monad-loops
+   - tdlib-types ^>= 0.4.0
+ 
+
+From 8eb9ecbc98c65a715469fdb8b67793ab375eda31 Mon Sep 17 00:00:00 2001
+From: Dmitry Bogatov <serenity@kaction.cc>
+Date: Sat, 18 Feb 2023 23:10:12 -0500
+Subject: [PATCH 2/2] Fix build with aeson >= 2.0.0
+
+---
+ src/TDLib/EventLoop.hs | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/TDLib/EventLoop.hs b/src/TDLib/EventLoop.hs
+index cf7a9b4..bd90b8e 100644
+--- a/src/TDLib/EventLoop.hs
++++ b/src/TDLib/EventLoop.hs
+@@ -1,3 +1,4 @@
++{-# LANGUAGE CPP #-}
+ {-# LANGUAGE ExistentialQuantification #-}
+ 
+ -- | A heavyweight TDLib effect intepreter written using event loop
+@@ -20,7 +21,11 @@ import Control.Monad
+ import Control.Monad.Loops
+ import Data.Aeson
+ import Data.ByteString.Lazy (toStrict)
++#if MIN_VERSION_aeson(2,0,0)
++import qualified Data.Aeson.KeyMap as HM
++#else
+ import qualified Data.HashMap.Strict as HM
++#endif
+ import Data.IntMap.Strict (IntMap)
+ import qualified Data.IntMap.Strict as M
+ import Data.Maybe
