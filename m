From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libwpd: migrate to by-name
Date: Sat, 28 Nov 2026 15:13:20 +0000
Message-ID: <594602.patch.2f76059a0f38@nixpkgs.nixlore.dev>
In-Reply-To: <594602@nixpkgs.nixlore.dev>
References: <594602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594602/commits/2f76059a0f382685b423f3ffc59ed2dc95263dd3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwpd/gcc-1.0.patch          | 12 ++++++
 pkgs/by-name/li/libwpd/package.nix            | 42 +++++++++++++++++++
 pkgs/development/libraries/libwpd/default.nix | 42 -------------------
 .../libraries/libwpd/gcc-1.0.patch            | 12 ------
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 54 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/li/libwpd/gcc-1.0.patch
 create mode 100644 pkgs/by-name/li/libwpd/package.nix
 delete mode 100644 pkgs/development/libraries/libwpd/default.nix
 delete mode 100644 pkgs/development/libraries/libwpd/gcc-1.0.patch

diff --git a/pkgs/by-name/li/libwpd/gcc-1.0.patch b/pkgs/by-name/li/libwpd/gcc-1.0.patch
new file mode 100644
index 000000000000..3059450b4531
--- /dev/null
+++ b/pkgs/by-name/li/libwpd/gcc-1.0.patch
@@ -0,0 +1,12 @@
+diff -Naur libwpd-0.10.3/src/lib/WPXTable.h libwpd-0.10.3-modified/src/lib/WPXTable.h
+--- libwpd-0.10.3/src/lib/WPXTable.h	2018-12-25 16:19:19.000000000 +0000
++++ libwpd-0.10.3-modified/src/lib/WPXTable.h	2024-01-21 05:41:23.623457028 +0000
+@@ -53,7 +53,7 @@
+ 	~WPXTable();
+ 	void insertRow();
+ 	void insertCell(unsigned char colSpan, unsigned char rowSpan, unsigned char borderBits);
+-	const WPXTableCell  *getCell(size_t i, size_t j)
++	const WPXTableCell  *getCell(std::size_t i, std::size_t j)
+ 	{
+ 		return &(m_tableRows[i])[j];
+ 	}
diff --git a/pkgs/by-name/li/libwpd/package.nix b/pkgs/by-name/li/libwpd/package.nix
new file mode 100644
index 000000000000..aacfc89cc555
--- /dev/null
+++ b/pkgs/by-name/li/libwpd/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zlib,
+  pkg-config,
+  glib,
+  libgsf,
+  libxml2,
+  librevenge,
+  boost,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libwpd";
+  version = "0.10.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/libwpd/libwpd-${finalAttrs.version}.tar.xz";
+    hash = "sha256-JGWwtmL9xdTjvrzcmnkCdxP7Ypyiv/BKPJJR/exC3Qk=";
+  };
+
+  patches = [ ./gcc-1.0.patch ];
+
+  buildInputs = [
+    glib
+    libgsf
+    libxml2
+    zlib
+    librevenge
+    boost
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = {
+    description = "Library for importing and exporting WordPerfect documents";
+    homepage = "https://libwpd.sourceforge.net/";
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/libwpd/default.nix b/pkgs/development/libraries/libwpd/default.nix
deleted file mode 100644
index aacfc89cc555..000000000000
--- a/pkgs/development/libraries/libwpd/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zlib,
-  pkg-config,
-  glib,
-  libgsf,
-  libxml2,
-  librevenge,
-  boost,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libwpd";
-  version = "0.10.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/libwpd/libwpd-${finalAttrs.version}.tar.xz";
-    hash = "sha256-JGWwtmL9xdTjvrzcmnkCdxP7Ypyiv/BKPJJR/exC3Qk=";
-  };
-
-  patches = [ ./gcc-1.0.patch ];
-
-  buildInputs = [
-    glib
-    libgsf
-    libxml2
-    zlib
-    librevenge
-    boost
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = {
-    description = "Library for importing and exporting WordPerfect documents";
-    homepage = "https://libwpd.sourceforge.net/";
-    license = lib.licenses.lgpl21;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/libraries/libwpd/gcc-1.0.patch b/pkgs/development/libraries/libwpd/gcc-1.0.patch
deleted file mode 100644
index 3059450b4531..000000000000
--- a/pkgs/development/libraries/libwpd/gcc-1.0.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -Naur libwpd-0.10.3/src/lib/WPXTable.h libwpd-0.10.3-modified/src/lib/WPXTable.h
---- libwpd-0.10.3/src/lib/WPXTable.h	2018-12-25 16:19:19.000000000 +0000
-+++ libwpd-0.10.3-modified/src/lib/WPXTable.h	2024-01-21 05:41:23.623457028 +0000
-@@ -53,7 +53,7 @@
- 	~WPXTable();
- 	void insertRow();
- 	void insertCell(unsigned char colSpan, unsigned char rowSpan, unsigned char borderBits);
--	const WPXTableCell  *getCell(size_t i, size_t j)
-+	const WPXTableCell  *getCell(std::size_t i, std::size_t j)
- 	{
- 		return &(m_tableRows[i])[j];
- 	}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23cb8d6e9105..b7b9430d200d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5630,7 +5630,6 @@ with pkgs;
 
   libva-minimal = callPackage ../development/libraries/libva { minimal = true; };
   libva = libva-minimal.override { minimal = false; };
-  libwpd = callPackage ../development/libraries/libwpd { };
 
   libxcrypt = callPackage ../development/libraries/libxcrypt {
     fetchurl = stdenv.fetchurlBoot;
