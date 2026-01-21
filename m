From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixODBC: 2.3.12 -> 2.3.14
Date: Wed, 21 Jan 2026 01:43:04 +0000
Message-ID: <482147.patch.d811de6ff5d7@nixpkgs.nixlore.dev>
In-Reply-To: <482147@nixpkgs.nixlore.dev>
References: <482147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482147/commits/d811de6ff5d705780143d2b01f6ee7446351daff
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lurcher/unixODBC/releases/tag/v2.3.14

- Add GitHub releases as primary source URL
      - Enable nix-update-script for automated updates
      - Keep official website/FTP as fallback sources
---
 pkgs/by-name/un/unixODBC/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unixODBC/package.nix b/pkgs/by-name/un/unixODBC/package.nix
index 15393de858d5..afde9c74a4df 100644
--- a/pkgs/by-name/un/unixODBC/package.nix
+++ b/pkgs/by-name/un/unixODBC/package.nix
@@ -2,18 +2,23 @@
   lib,
   stdenv,
   fetchurl,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "unixODBC";
-  version = "2.3.12";
+  version = "2.3.14";
 
   src = fetchurl {
     urls = [
+      # GitHub tag format changed from "2.3.12" to "v2.3.13" starting with 2.3.13
+      "https://github.com/lurcher/unixODBC/releases/download/${
+        if lib.versionAtLeast version "2.3.13" then "v${version}" else version
+      }/${pname}-${version}.tar.gz"
       "ftp://ftp.unixodbc.org/pub/unixODBC/${pname}-${version}.tar.gz"
       "https://www.unixodbc.org/${pname}-${version}.tar.gz"
     ];
-    sha256 = "sha256-8hBQFEXOIb9ge6Ue+MEl4Q4i3/3/7Dd2RkYt9fAZFew=";
+    hash = "sha256-TigU3j4B/DCwufdeg7taupGrA4TulRKGUEu3AgVSR3E=";
   };
 
   configureFlags = [
@@ -21,6 +26,12 @@ stdenv.mkDerivation rec {
     "--sysconfdir=/etc"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=^v?([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "ODBC driver manager for Unix";
     homepage = "https://www.unixodbc.org/";
