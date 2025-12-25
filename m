From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgsf: modernize
Date: Thu, 25 Dec 2025 15:13:59 +0000
Message-ID: <474133.patch.88dbfb132a26@nixpkgs.nixlore.dev>
In-Reply-To: <474133@nixpkgs.nixlore.dev>
References: <474133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474133/commits/88dbfb132a26619a804b1c2403bba485778804fe
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgsf/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libgsf/package.nix b/pkgs/by-name/li/libgsf/package.nix
index 800cb5c0f28f..4b62c9e28ca6 100644
--- a/pkgs/by-name/li/libgsf/package.nix
+++ b/pkgs/by-name/li/libgsf/package.nix
@@ -18,7 +18,7 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libgsf";
   version = "1.14.54";
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "libgsf";
-    rev = "LIBGSF_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    tag = "LIBGSF_${lib.replaceString "." "_" finalAttrs.version}";
     hash = "sha256-jry6Ezzm3uEofIsJd97EzX+qoOjQEb3H1Y8o65nqmeo=";
   };
 
@@ -69,12 +69,6 @@ stdenv.mkDerivation rec {
     libiconv
   ];
 
-  doCheck = true;
-
-  preCheck = ''
-    patchShebangs ./tests/
-  '';
-
   # checking pkg-config is at least version 0.9.0... ./configure: line 15213: no: command not found
   # configure: error: in `/build/libgsf-1.14.50':
   # configure: error: The pkg-config script could not be found or is too old.  Make sure it
@@ -83,9 +77,15 @@ stdenv.mkDerivation rec {
     export PKG_CONFIG="$(command -v "$PKG_CONFIG")"
   '';
 
+  doCheck = true;
+
+  preCheck = ''
+    patchShebangs ./tests/
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = finalAttrs.pname;
       versionPolicy = "odd-unstable";
     };
   };
@@ -102,4 +102,4 @@ stdenv.mkDerivation rec {
       dealing with different structured file formats.
     '';
   };
-}
+})
