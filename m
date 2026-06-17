From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedds: 0.10.5 -> 11.0.1
Date: Wed, 17 Jun 2026 21:22:12 +0000
Message-ID: <532790.patch.9a2629a49ec1@nixpkgs.nixlore.dev>
In-Reply-To: <532790@nixpkgs.nixlore.dev>
References: <532790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532790/commits/9a2629a49ec1537d307f8d3bfbd36978b8598439
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove obsolete 0001-Use-full-path-in-pkgconfig.patch, as upstream
now uses @CYCLONEDDS_PKG_CONFIG_INCLUDEDIR@ and
@CYCLONEDDS_PKG_CONFIG_LIBDIR@ natively.
---
 .../0001-Use-full-path-in-pkgconfig.patch     | 26 -------------------
 pkgs/by-name/cy/cyclonedds/package.nix        |  8 ++----
 2 files changed, 2 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/cy/cyclonedds/0001-Use-full-path-in-pkgconfig.patch

diff --git a/pkgs/by-name/cy/cyclonedds/0001-Use-full-path-in-pkgconfig.patch b/pkgs/by-name/cy/cyclonedds/0001-Use-full-path-in-pkgconfig.patch
deleted file mode 100644
index 5d41552df37c..000000000000
--- a/pkgs/by-name/cy/cyclonedds/0001-Use-full-path-in-pkgconfig.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 4534f88f676d9a07a227aed7b56255dd84d2b906 Mon Sep 17 00:00:00 2001
-From: Pascal Bach <pascal.bach@nextrem.ch>
-Date: Mon, 3 Oct 2022 22:57:34 +0200
-Subject: [PATCH] Use full path in pkgconfig
-
-Signed-off-by: Pascal Bach <pascal.bach@nextrem.ch>
----
- PkgConfig.pc.in | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/PkgConfig.pc.in b/PkgConfig.pc.in
-index 381e2343..93860ff0 100644
---- a/PkgConfig.pc.in
-+++ b/PkgConfig.pc.in
-@@ -1,6 +1,6 @@
- prefix=@CMAKE_INSTALL_PREFIX@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
--libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
-+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
- 
- Name: @PROJECT_NAME@
- Description: Eclipse Cyclone DDS library
--- 
-2.37.3
-
diff --git a/pkgs/by-name/cy/cyclonedds/package.nix b/pkgs/by-name/cy/cyclonedds/package.nix
index ec54083be952..e358d7f7f03b 100644
--- a/pkgs/by-name/cy/cyclonedds/package.nix
+++ b/pkgs/by-name/cy/cyclonedds/package.nix
@@ -7,19 +7,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclonedds";
-  version = "0.10.5";
+  version = "11.0.1";
 
   src = fetchFromGitHub {
     owner = "eclipse-cyclonedds";
     repo = "cyclonedds";
     rev = finalAttrs.version;
-    sha256 = "sha256-MQVUZ7PkxauoPpfxlhhAtsKztMe9tcZOpOzshuz/eb8=";
+    sha256 = "sha256-+p1J6xEwrUPLheuQL4gm4x1e6rH/+qYsWc9eeJrmRR4=";
   };
 
-  patches = [
-    ./0001-Use-full-path-in-pkgconfig.patch
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   meta = {
