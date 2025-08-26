From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql-workbench: fix build by adding zstd to buildInputs, sort deps
Date: Tue, 26 Aug 2025 23:01:50 +0000
Message-ID: <437322.patch.d5779046ae34@nixpkgs.nixlore.dev>
In-Reply-To: <437322@nixpkgs.nixlore.dev>
References: <437322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437322/commits/d5779046ae349b05c0628ee4ea0acbcf8a0c6cc3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql-workbench/package.nix | 39 +++++++++++----------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
index 967f2ad1dd8e..f5c055528b47 100644
--- a/pkgs/by-name/my/mysql-workbench/package.nix
+++ b/pkgs/by-name/my/mysql-workbench/package.nix
@@ -6,9 +6,9 @@
   replaceVars,
 
   cmake,
+  jre,
   ninja,
   pkg-config,
-  jre,
   swig,
   wrapGAppsHook3,
 
@@ -17,25 +17,27 @@
   glibc,
   sudo,
 
+  python3Packages,
+
   cairo,
   mysql,
   libiodbc,
   proj,
 
   antlr4_13,
+  boost,
+  gdal,
   gtkmm3,
-  libxml2,
   libmysqlconnectorcpp,
-  vsqlite,
-  gdal,
-  boost,
+  libsecret,
   libssh,
-  openssl,
-  rapidjson,
   libuuid,
+  libxml2,
   libzip,
-  libsecret,
-  python3Packages,
+  openssl,
+  rapidjson,
+  vsqlite,
+  zstd,
 }:
 
 let
@@ -94,28 +96,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    jre
     ninja
     pkg-config
-    jre
     swig_4_2
     wrapGAppsHook3
   ];
 
   buildInputs = [
     antlr4_13.runtime.cpp
+    boost
+    gdal
     gtkmm3
-    (libxml2.override { enableHttp = true; })
+    libiodbc
     libmysqlconnectorcpp
-    vsqlite
-    gdal
-    boost
+    libsecret
     libssh
-    openssl
-    rapidjson
     libuuid
+    (libxml2.override { enableHttp = true; })
     libzip
-    libsecret
-    libiodbc
+    openssl
+    rapidjson
+    vsqlite
+    zstd
 
     bash # for shebangs
 
