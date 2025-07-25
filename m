From: "Patrick Shaw" <pshaw@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 2.6.2 -> 3.0.0 via nix-update + .gz -> .xz
Date: Fri, 25 Jul 2025 04:29:22 +0000
Message-ID: <428228.patch.3b76b7dd0b3a@nixpkgs.nixlore.dev>
In-Reply-To: <428228@nixpkgs.nixlore.dev>
References: <428228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428228/commits/3b76b7dd0b3a1a910f20b86a0b59988caa71aa8b
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The archive format was changed in new versions. Hence .gz -> .xz
---
 pkgs/by-name/ke/kea/dont-create-var.patch | 28 -----------------------
 pkgs/by-name/ke/kea/package.nix           | 16 +++----------
 2 files changed, 3 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/ke/kea/dont-create-var.patch

diff --git a/pkgs/by-name/ke/kea/dont-create-var.patch b/pkgs/by-name/ke/kea/dont-create-var.patch
deleted file mode 100644
index 53e05b5b62b8..000000000000
--- a/pkgs/by-name/ke/kea/dont-create-var.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/Makefile.am b/Makefile.am
-index 10708e7..d4efd73 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -150,13 +150,6 @@ cppcheck:
- docs:
- 	$(MAKE) -C doc/sphinx
- 
--
--# These steps are necessary during installation
--install-exec-hook:
--	mkdir -p $(DESTDIR)${localstatedir}/log/
--	mkdir -p $(DESTDIR)${localstatedir}/lib/${PACKAGE_NAME}
--	mkdir -p $(DESTDIR)${runstatedir}/${PACKAGE_NAME}
--
- EXTRA_DIST  = tools/path_replacer.sh
- EXTRA_DIST += tools/mk_cfgrpt.sh
- 
-diff --git a/src/lib/dhcpsrv/Makefile.am b/src/lib/dhcpsrv/Makefile.am
-index a0a0289..ba42f8a 100644
---- a/src/lib/dhcpsrv/Makefile.am
-+++ b/src/lib/dhcpsrv/Makefile.am
-@@ -408,5 +408,3 @@ libkea_dhcpsrv_parsers_include_HEADERS = \
- 	parsers/simple_parser4.h \
- 	parsers/simple_parser6.h
- 
--install-data-local:
--	$(mkinstalldirs) $(DESTDIR)$(dhcp_data_dir)
diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 4b26df50523a..bc3f0fbc1bde 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -24,23 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "kea";
-  version = "2.6.2"; # only even minor versions are stable
+  version = "3.0.0"; # only even minor versions are stable
 
   src = fetchurl {
-    url = "https://ftp.isc.org/isc/${pname}/${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-ilC2MQNzS1nDuGGczWdm0t/uPwLjpfnzq8HNVfcPpCQ=";
+    url = "https://ftp.isc.org/isc/${pname}/${version}/${pname}-${version}.tar.xz";
+    hash = "sha256-v5Y9HhCVHYxXDGBCr8zyfHCdReA4E70mOde7HPxP7nY=";
   };
 
-  patches = [
-    ./dont-create-var.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace ./src/bin/keactrl/Makefile.am --replace '@sysconfdir@' "$out/etc"
-    # darwin special-casing just causes trouble
-    substituteInPlace ./m4macros/ax_crypto.m4 --replace 'apple-darwin' 'nope'
-  '';
-
   outputs = [
     "out"
     "doc"
