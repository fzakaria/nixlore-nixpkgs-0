From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] partclone: 0.3.38 -> 0.3.48
Date: Mon, 07 Sep 2026 11:10:06 +0000
Message-ID: <560839.patch.a9b682abf4fc@nixpkgs.nixlore.dev>
In-Reply-To: <560839@nixpkgs.nixlore.dev>
References: <560839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560839/commits/a9b682abf4fc26fbb2fe9af6f7e56f776d55ad7f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/partclone/package.nix | 30 +++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
index a117261edd63..2f396ff7dd20 100644
--- a/pkgs/by-name/pa/partclone/package.nix
+++ b/pkgs/by-name/pa/partclone/package.nix
@@ -3,36 +3,62 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  libtool,
+  libxslt,
   pkg-config,
+  liburcu,
   libuuid,
   e2fsprogs,
   nilfs-utils,
   ntfs3g,
   openssl,
+  xxhash,
+  zlib,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "partclone";
-  version = "0.3.38";
+  version = "0.3.48";
 
   src = fetchFromGitHub {
     owner = "Thomas-Tsai";
     repo = "partclone";
     rev = finalAttrs.version;
-    sha256 = "sha256-lWnGi8giz7vzdBnuth55h0VMuNyCQaCclRqPJdm0I14=";
+    hash = "sha256-mN4hIIFBHCawpHq6qGcSmBTsuQk2/gngSgnXMka1HTA=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
+    docbook_xml_dtd_45
+    docbook_xsl
+    libtool
+    libxslt
     pkg-config
   ];
+
+  postPatch = ''
+    substituteInPlace docs/Makefile.am \
+      --replace-fail 'http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl' \
+                     '${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl'
+    substituteInPlace docs/*.xml \
+      --replace-fail 'http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd' \
+                     '${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd'
+  '';
+
   buildInputs = [
     e2fsprogs
+    liburcu
     libuuid
     stdenv.cc.libc
     nilfs-utils
     ntfs3g
     openssl
+    xxhash
+    zlib
+    zstd
     (lib.getOutput "static" stdenv.cc.libc)
   ];
 
