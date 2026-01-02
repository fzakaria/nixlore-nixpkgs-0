From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] haskellPackages.lukko: vendor patch from opened pr
Date: Fri, 02 Jan 2026 22:15:58 +0000
Message-ID: <476389.patch.3536d06e0c34@nixpkgs.nixlore.dev>
In-Reply-To: <476389@nixpkgs.nixlore.dev>
References: <476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476389/commits/3536d06e0c343363dc5c0873f3f0ea582beb0a05
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  6 +---
 .../patches/lukko-ofd-locking-32bit.patch     | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/lukko-ofd-locking-32bit.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fa83e22bb9d0..07b6269bedf3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -486,11 +486,7 @@ with haskellLib;
   # Fix 32bit struct being used for 64bit syscall on 32bit platforms
   # https://github.com/haskellari/lukko/issues/15
   lukko = appendPatches [
-    (fetchpatch {
-      name = "lukko-ofd-locking-32bit.patch";
-      url = "https://github.com/haskellari/lukko/pull/32/commits/4e69ffad996c3771f50017b97375af249dd17c85.patch";
-      sha256 = "0n8vig48irjz0jckc20dzc23k16fl5hznrc0a81y02ms72msfwi1";
-    })
+    ./patches/lukko-ofd-locking-32bit.patch
   ] super.lukko;
 
   # Relax version constraints (network < 3.2, text < 2.1)
diff --git a/pkgs/development/haskell-modules/patches/lukko-ofd-locking-32bit.patch b/pkgs/development/haskell-modules/patches/lukko-ofd-locking-32bit.patch
new file mode 100644
index 000000000000..277200a79188
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/lukko-ofd-locking-32bit.patch
@@ -0,0 +1,32 @@
+From 4e69ffad996c3771f50017b97375af249dd17c85 Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Thu, 29 Dec 2022 19:20:09 +0000
+Subject: [PATCH] Always use 64-bit file offsets
+
+Previously, OFD locking was broken on 32-bit, because it would somehow
+end up using the 64-bit fcntl() function, but pass it 32-bit off_t
+values in struct flock.  To fix this, tell libc to use always use
+64-bit file offsets.
+
+This is the same fix that was applied for a similar issue in GHC[1].
+
+[1]: https://gitlab.haskell.org/ghc/ghc/-/commit/9853fc5e3556e733b56976b0a2fce9e82130a9ef
+
+Fixes: https://github.com/haskellari/lukko/issues/15
+---
+ src-ofd/Lukko/OFD.hsc | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src-ofd/Lukko/OFD.hsc b/src-ofd/Lukko/OFD.hsc
+index b4b9074..82e1170 100644
+--- a/src-ofd/Lukko/OFD.hsc
++++ b/src-ofd/Lukko/OFD.hsc
+@@ -33,6 +33,7 @@ module Lukko.OFD (
+     hUnlock,
+     ) where
+ 
++#define _FILE_OFFSET_BITS 64
+ #define _GNU_SOURCE
+ #include <unistd.h>
+ 
+
