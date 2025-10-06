From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] civetweb: 1.15 -> 1.16
Date: Mon, 06 Oct 2025 15:48:13 +0000
Message-ID: <449178.patch.8801ef9e5fb7@nixpkgs.nixlore.dev>
In-Reply-To: <449178@nixpkgs.nixlore.dev>
References: <449178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449178/commits/8801ef9e5fb734270a9ee14777ceedbb4ccca3af
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://github.com/civetweb/civetweb/releases/tag/v1.16
(cherry picked from commit c6865071169c19978760626e936f12f9c8bf40f3)
---
 .../ci/civetweb/fix-pkg-config-files.patch    | 43 +++++++++++++++++++
 pkgs/by-name/ci/civetweb/package.nix          | 14 +++---
 2 files changed, 52 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ci/civetweb/fix-pkg-config-files.patch

diff --git a/pkgs/by-name/ci/civetweb/fix-pkg-config-files.patch b/pkgs/by-name/ci/civetweb/fix-pkg-config-files.patch
new file mode 100644
index 000000000000..2557ee38ae0a
--- /dev/null
+++ b/pkgs/by-name/ci/civetweb/fix-pkg-config-files.patch
@@ -0,0 +1,43 @@
+From 69b825ef5daebdb6e3b51ce23663003807028634 Mon Sep 17 00:00:00 2001
+From: Thomas Gerbet <thomas@gerbet.me>
+Date: Sun, 28 Sep 2025 21:45:34 +0200
+Subject: [PATCH] Use `@CMAKE_INSTALL_FULL_*DIR@` in pkg-config files
+
+This make possible to install to absolute paths and not only to relative
+paths.
+---
+ cmake/civetweb-cpp.pc.in | 4 ++--
+ cmake/civetweb.pc.in     | 4 ++--
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/cmake/civetweb-cpp.pc.in b/cmake/civetweb-cpp.pc.in
+index ca1232c5..dc2d99e3 100644
+--- a/cmake/civetweb-cpp.pc.in
++++ b/cmake/civetweb-cpp.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+ 
+ Name: @PROJECT_NAME@-cpp
+ Description: generic graph library
+diff --git a/cmake/civetweb.pc.in b/cmake/civetweb.pc.in
+index 27cea8f1..dd669c5f 100644
+--- a/cmake/civetweb.pc.in
++++ b/cmake/civetweb.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+ 
+ Name: @PROJECT_NAME@
+ Description: generic graph library
+-- 
+2.51.0
+
diff --git a/pkgs/by-name/ci/civetweb/package.nix b/pkgs/by-name/ci/civetweb/package.nix
index 5691d1af3233..0527c970e037 100644
--- a/pkgs/by-name/ci/civetweb/package.nix
+++ b/pkgs/by-name/ci/civetweb/package.nix
@@ -5,17 +5,21 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "civetweb";
-  version = "1.15";
+  version = "1.16";
 
   src = fetchFromGitHub {
     owner = "civetweb";
     repo = "civetweb";
-    rev = "v${version}";
-    sha256 = "sha256-Qh6BGPk7a01YzCeX42+Og9M+fjXRs7kzNUCyT4mYab4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eXb5f2jhtfxDORG+JniSy17kzB7A4vM0UnUQAfKTquU=";
   };
 
+  patches = [
+    ./fix-pkg-config-files.patch
+  ];
+
   outputs = [
     "out"
     "dev"
@@ -48,4 +52,4 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/civetweb/civetweb";
     license = [ lib.licenses.mit ];
   };
-}
+})
