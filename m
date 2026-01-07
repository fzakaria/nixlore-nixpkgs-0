From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wget2: 2.2.0 -> 2.2.1
Date: Wed, 07 Jan 2026 20:30:42 +0000
Message-ID: <477858.patch.2b3ac75032e9@nixpkgs.nixlore.dev>
In-Reply-To: <477858@nixpkgs.nixlore.dev>
References: <477858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477858/commits/2b3ac75032e93f766a84fc903214350b81fd9ffb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-69194 and CVE-2025-69195.
https://www.openwall.com/lists/oss-security/2026/01/07/1

https://lists.gnu.org/archive/html/info-gnu/2026-01/msg00000.html
(cherry picked from commit 8a80d9b3c8e24ccc4c12a9af5fe03af8874800ca)
---
 pkgs/by-name/wg/wget2/gettext-0.25.patch | 25 ------------------------
 pkgs/by-name/wg/wget2/package.nix        |  8 ++------
 2 files changed, 2 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/wg/wget2/gettext-0.25.patch

diff --git a/pkgs/by-name/wg/wget2/gettext-0.25.patch b/pkgs/by-name/wg/wget2/gettext-0.25.patch
deleted file mode 100644
index b165eba642d9..000000000000
--- a/pkgs/by-name/wg/wget2/gettext-0.25.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 7429f614..67b0bf0c 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -410,17 +410,11 @@ test "${ENABLE_XATTR}" = "yes" && AC_DEFINE([ENABLE_XATTR], 1,
- #
- # Gettext
- #
--m4_ifdef([AM_GNU_GETTEXT], [
--  AM_GNU_GETTEXT([external],[need-ngettext])
--  AC_CONFIG_FILES([po/Makefile.in])
--  have_po=yes
--], [
--  have_po=no
--])
--m4_ifdef([AM_GNU_GETTEXT_VERSION], [
-+AM_GNU_GETTEXT([external],[need-ngettext])
-+AC_CONFIG_FILES([po/Makefile.in])
-+have_po=yes
- #do not indent here
- AM_GNU_GETTEXT_VERSION([0.21])
--])
- AM_CONDITIONAL([HAVE_PO], [ test "$have_po" = "yes" ])
- 
- #
diff --git a/pkgs/by-name/wg/wget2/package.nix b/pkgs/by-name/wg/wget2/package.nix
index b573d532ea4b..5708127cbbf4 100644
--- a/pkgs/by-name/wg/wget2/package.nix
+++ b/pkgs/by-name/wg/wget2/package.nix
@@ -28,7 +28,7 @@
 
 stdenv.mkDerivation rec {
   pname = "wget2";
-  version = "2.2.0";
+  version = "2.2.1";
 
   outputs = [
     "out"
@@ -40,13 +40,9 @@ stdenv.mkDerivation rec {
     owner = "gnuwget";
     repo = "wget2";
     tag = "v${version}";
-    hash = "sha256-0tOoStZHr5opehFmuQdFRPYvOv8IMrDTBNFtoweY3VM=";
+    hash = "sha256-od5Zyeod3auMY3u0IxMEMHnGeKGzEgMk+W5jjMQqSXc=";
   };
 
-  patches = [
-    ./gettext-0.25.patch
-  ];
-
   # wget2_noinstall contains forbidden reference to /build/
   postPatch = ''
     substituteInPlace src/Makefile.am \
