From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autopanosiftc: drop
Date: Mon, 06 Oct 2025 05:19:10 +0000
Message-ID: <449025.patch.b98fb4b5563c@nixpkgs.nixlore.dev>
In-Reply-To: <449025@nixpkgs.nixlore.dev>
References: <449025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449025/commits/b98fb4b5563c6ac2b81878f64a21c196059ae1e0
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unmaintained upstream, with the last release being from 2009, and fails
to build with CMake 4. Its only known usage (in hugin, where it has been
considered deprecated upstream since 2011) has been removed. Drop the package.
---
 pkgs/by-name/au/autopanosiftc/package.nix | 44 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/au/autopanosiftc/package.nix

diff --git a/pkgs/by-name/au/autopanosiftc/package.nix b/pkgs/by-name/au/autopanosiftc/package.nix
deleted file mode 100644
index 358bce7edefd..000000000000
--- a/pkgs/by-name/au/autopanosiftc/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  libpng,
-  libtiff,
-  libjpeg,
-  panotools,
-  libxml2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "autopano-sift-C";
-  version = "2.5.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/hugin/autopano-sift-C-${version}.tar.gz";
-    sha256 = "0dqk8ff82gmy4v5ns5nr9gpzkc1p7c2y8c8fkid102r47wsjk44s";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    libpng
-    libtiff
-    libjpeg
-    panotools
-    libxml2
-  ];
-
-  patches = [
-    (fetchurl {
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/autopano-sift-C/files/autopano-sift-C-2.5.1-lm.patch?id=dec60bb6900d6ebdaaa6aa1dcb845b30b739f9b5";
-      sha256 = "1bfcr5sps0ip9gl4jprji5jgf9wkczz6d2clsjjlbsy8r3ixi3lv";
-    })
-  ];
-
-  meta = {
-    homepage = "http://hugin.sourceforge.net/";
-    description = "Implementation in C of the autopano-sift algorithm for automatically stitching panoramas";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6fa74f0f033d..6443643c441e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -486,6 +486,7 @@ mapAliases {
   autoconf213 = throw "'autoconf213' has been removed in favor of 'autoconf'"; # Added 2025-07-21
   autoconf264 = throw "'autoconf264' has been removed in favor of 'autoconf'"; # Added 2025-07-21
   automake111x = throw "'automake111x' has been removed in favor of 'automake'"; # Added 2025-07-21
+  autopanosiftc = throw "'autopanosiftc' has been removed, as it is unmaintained upstream"; # Added 2025-10-07
   autoReconfHook = throw "You meant 'autoreconfHook', with a lowercase 'r'."; # preserve, reason: common typo
   autoreconfHook264 = throw "'autoreconfHook264' has been removed in favor of 'autoreconfHook'"; # Added 2025-07-21
   aumix = throw "'aumix' has been removed due to lack of maintenance upstream. Consider using 'pamixer' for CLI or 'pavucontrol' for GUI"; # Added 2024-09-14
