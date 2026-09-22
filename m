From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtool_1_5: drop
Date: Tue, 22 Sep 2026 17:24:59 +0000
Message-ID: <565940.patch.57f812e51ece@nixpkgs.nixlore.dev>
In-Reply-To: <565940@nixpkgs.nixlore.dev>
References: <565940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565940/commits/57f812e51ecee87ba4948b5a5744adeaf03318c0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libtool 1.5.26 was released a looooong time ago (February 2008), and
libtool 2 replaced it. it had exactly one consumer in-tree
(canon-cups-ufr2), which works fine with libtool_2, so we remove it
entirely not.

if repology is to be believed, we are essentially the only repository
still packaging this ancient version:
https://repology.amdmi3.ru/project/libtool/versions.
---
 pkgs/by-name/li/libtool_1_5/package.nix | 50 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/li/libtool_1_5/package.nix

diff --git a/pkgs/by-name/li/libtool_1_5/package.nix b/pkgs/by-name/li/libtool_1_5/package.nix
deleted file mode 100644
index 7258279ff072..000000000000
--- a/pkgs/by-name/li/libtool_1_5/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  m4,
-  perl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libtool";
-  version = "1.5.26";
-
-  src = fetchurl {
-    url = "mirror://gnu/libtool/libtool-${finalAttrs.version}.tar.gz";
-    sha256 = "029ggq5kri1gjn6nfqmgw4w920gyfzscjjxbsxxidal5zqsawd8w";
-  };
-
-  nativeBuildInputs = [ m4 ];
-  buildInputs = [ perl ];
-
-  strictDeps = true;
-
-  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
-  # "fixed" path in generated files!
-  dontPatchShebangs = true;
-  dontFixLibtool = true;
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Generic library support script";
-
-    longDescription = ''
-      GNU libtool is a generic library support script.  Libtool hides
-      the complexity of using shared libraries behind a consistent,
-      portable interface.
-
-      To use libtool, add the new generic library building commands to
-      your Makefile, Makefile.in, or Makefile.am.  See the
-      documentation for details.
-    '';
-
-    homepage = "https://www.gnu.org/software/libtool/";
-
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-
-    mainProgram = "libtool";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index da334bcb1dda..eef772124785 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1423,6 +1423,7 @@ mapAliases {
   libtap = throw "libtap has been removed, as it was unused and deprecated by its author in favour of cmocka"; # Added 2025-09-16
   libtcod = throw "'libtcod' has been removed due to being unused and having an incompatible build-system"; # Added 2025-10-04
   libtensorflow-bin = throw "'libtensorflow-bin' has been renamed to/replaced by 'libtensorflow'"; # Converted to throw 2025-10-27
+  libtool_1_5 = throw "'libtool_1_5' has been removed in favor of 'libtool'"; # Added 2026-09-22
   libtorrent = throw "'libtorrent' has been renamed to 'libtorrent-rakshasa' for clearer distinction from 'libtorrent-rasterbar'"; # Added 2025-09-10
   libtransmission = throw "libtransmission_3 has been removed in favour of libtransmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Converted to throw 2025-10-26
   libtransmission_3 = throw "libtransmission_3 has been removed in favour of libtransmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Converted to throw 2025-10-26
