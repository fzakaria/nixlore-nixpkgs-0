From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mtools: removed obsolete patch and configureFlag
Date: Sun, 27 Sep 2026 21:29:34 +0000
Message-ID: <567661.patch.ddc827c22891@nixpkgs.nixlore.dev>
In-Reply-To: <567661@nixpkgs.nixlore.dev>
References: <567661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567661/commits/ddc827c228916f4a38acb13ccd9a56ff04b73382
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was added in 9b1a70f1ac59a0dea562ebf39907042c53e488ae which says
"mtools: fix build on darwin", however it builds fine without the patch
and configure flag so its not needed anymore
---
 pkgs/by-name/mt/mtools/UNUSED-darwin.patch | 11 -----------
 pkgs/by-name/mt/mtools/package.nix         |  5 -----
 2 files changed, 16 deletions(-)
 delete mode 100644 pkgs/by-name/mt/mtools/UNUSED-darwin.patch

diff --git a/pkgs/by-name/mt/mtools/UNUSED-darwin.patch b/pkgs/by-name/mt/mtools/UNUSED-darwin.patch
deleted file mode 100644
index 46b790afd30a..000000000000
--- a/pkgs/by-name/mt/mtools/UNUSED-darwin.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- mtools/sysincludes.h.orig	2017-04-01 20:59:46.083196540 +0100
-+++ mtools/sysincludes.h	2017-04-01 20:59:12.855030456 +0100
-@@ -103,7 +103,7 @@
- # define PACKED __attribute__ ((packed))
- # if __GNUC__ == 2 && __GNUC_MINOR__ > 6 || __GNUC__ >= 3
- /* gcc 2.6.3 doesn't have "unused" */		/* mool */
--#  define UNUSED(x) x __attribute__ ((unused));x
-+#  define UNUSED(x) x
- #  define UNUSEDP __attribute__ ((unused))
- # else
- #  define UNUSED(x) x
diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
index ab7f663210e1..ce6b572231e1 100644
--- a/pkgs/by-name/mt/mtools/package.nix
+++ b/pkgs/by-name/mt/mtools/package.nix
@@ -14,11 +14,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-b+UZNYPW58Wdp15j1yNPdsCwfK8zsQOJT0b2aocf/J8=";
   };
 
-  patches = lib.optional stdenv.hostPlatform.isDarwin ./UNUSED-darwin.patch;
-
-  # fails to find X on darwin
-  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--without-x";
-
   outputs = [
     "out"
     "info"
