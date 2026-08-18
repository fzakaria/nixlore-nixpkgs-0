From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hpe-ltfs: drop
Date: Tue, 18 Aug 2026 02:58:45 +0000
Message-ID: <553788.patch.189fac3adbe1@nixpkgs.nixlore.dev>
In-Reply-To: <553788@nixpkgs.nixlore.dev>
References: <553788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553788/commits/189fac3adbe195c0de5139407ab7a4d640e09c1d
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpe-ltfs/package.nix         | 47 --------------------
 pkgs/by-name/hp/hpe-ltfs/remove-sysctl.patch | 14 ------
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 1 insertion(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/hp/hpe-ltfs/package.nix
 delete mode 100644 pkgs/by-name/hp/hpe-ltfs/remove-sysctl.patch

diff --git a/pkgs/by-name/hp/hpe-ltfs/package.nix b/pkgs/by-name/hp/hpe-ltfs/package.nix
deleted file mode 100644
index 9552feca3384..000000000000
--- a/pkgs/by-name/hp/hpe-ltfs/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fuse,
-  icu66,
-  pkg-config,
-  libxml2,
-  libuuid,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "3.4.2_Z7550-02501";
-  pname = "hpe-ltfs";
-
-  src = fetchFromGitHub {
-    rev = finalAttrs.version;
-    owner = "nix-community";
-    repo = "hpe-ltfs";
-    sha256 = "193593hsc8nf5dn1fkxhzs1z4fpjh64hdkc8q6n9fgplrpxdlr4s";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/ltfs";
-
-  # include sys/sysctl.h is deprecated in glibc. The sysctl calls are only used
-  # for Apple to determine the kernel version. Because this build only targets
-  # Linux is it safe to remove.
-  patches = [ ./remove-sysctl.patch ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    fuse
-    icu66
-    libxml2
-    libuuid
-  ];
-
-  meta = {
-    description = "HPE's implementation of the open-source tape filesystem standard ltfs";
-    homepage = "https://support.hpe.com/hpesc/public/km/product/1009214665/Product";
-    license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.redvers ];
-    platforms = lib.platforms.linux;
-    downloadPage = "https://github.com/nix-community/hpe-ltfs";
-  };
-})
diff --git a/pkgs/by-name/hp/hpe-ltfs/remove-sysctl.patch b/pkgs/by-name/hp/hpe-ltfs/remove-sysctl.patch
deleted file mode 100644
index 35b56522a5bb..000000000000
--- a/pkgs/by-name/hp/hpe-ltfs/remove-sysctl.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/libltfs/arch/arch_info.c b/src/libltfs/arch/arch_info.c
-index 179428f..114acf0 100644
---- a/src/libltfs/arch/arch_info.c
-+++ b/src/libltfs/arch/arch_info.c
-@@ -47,9 +47,6 @@
- */
- 
- #include "libltfs/ltfs.h"
--#ifndef mingw_PLATFORM
--#include <sys/sysctl.h>
--#endif
- #include <sys/types.h>
- #include <sys/stat.h>
- #include <unistd.h>
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d2ebe0f946ff..75f61f28ae54 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1099,6 +1099,7 @@ mapAliases {
   hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
   hors = throw "'hors' has been removed due to being unmaintained upstream"; # Added 2026-05-04
   hostPlatform = warnAlias "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-28
+  hpe-ltfs = throw "'hpe-ltfs' has been removed due to being unmaintained and no longer offered upstream"; # Added 2026-08-17
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
