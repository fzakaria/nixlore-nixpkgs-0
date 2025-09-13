From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: fix compilation against gcc15
Date: Sat, 13 Sep 2025 14:09:58 +0000
Message-ID: <442632.patch.44f169c5e837@nixpkgs.nixlore.dev>
In-Reply-To: <442632@nixpkgs.nixlore.dev>
References: <442632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442632/commits/44f169c5e837967cf74e959c2003846b6c041f17
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/gcc15-fixes.patch | 24 ++++++++++++++++++++++++
 pkgs/by-name/x2/x265/package.nix       |  3 +++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/x2/x265/gcc15-fixes.patch

diff --git a/pkgs/by-name/x2/x265/gcc15-fixes.patch b/pkgs/by-name/x2/x265/gcc15-fixes.patch
new file mode 100644
index 000000000000..ce89375861b9
--- /dev/null
+++ b/pkgs/by-name/x2/x265/gcc15-fixes.patch
@@ -0,0 +1,24 @@
+From 43e696a388ddf4ce5f4b9f756e726544b6310092 Mon Sep 17 00:00:00 2001
+From: ReenigneArcher <reenignearcher@gmail.com>
+Date: Wed, 9 Jul 2025 14:41:33 +0000
+Subject: [PATCH] fix(dynamicHDR10): undefined-uint8_t
+
+---
+ source/dynamicHDR10/json11/json11.cpp | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/source/dynamicHDR10/json11/json11.cpp b/source/dynamicHDR10/json11/json11.cpp
+index 762577735..c111ebb82 100644
+--- a/dynamicHDR10/json11/json11.cpp
++++ b/dynamicHDR10/json11/json11.cpp
+@@ -22,6 +22,7 @@
+ #include "json11.h"
+ #include <cassert>
+ #include <cmath>
++#include <cstdint>
+ #include <cstdlib>
+ #include <cstdio>
+ #include <limits>
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 54c93e9d7b69..a7b00775e138 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -55,6 +55,9 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./darwin-__rdtsc.patch
+    # fix compilation with gcc15
+    # https://bitbucket.org/multicoreware/x265_git/pull-requests/36
+    ./gcc15-fixes.patch
   ]
   # TODO: remove after update to version 4.2
   ++ lib.optionals (stdenv.hostPlatform.isAarch32 && stdenv.hostPlatform.isLinux) [
