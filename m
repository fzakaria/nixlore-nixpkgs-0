From: "Lukas Werling" <lukas@lwrl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canon-cups-ufr2: 6.00 -> 6.20
Date: Sun, 11 Jan 2026 16:39:59 +0000
Message-ID: <479087.patch.90a2010ef6ad@nixpkgs.nixlore.dev>
In-Reply-To: <479087@nixpkgs.nixlore.dev>
References: <479087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479087/commits/90a2010ef6ade85abdc0c3c89bfce04470cdb42f
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canon-cups-ufr2/package.nix               | 8 ++++----
 .../canon-cups-ufr2/replace_incorrect_int_with_char.patch | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index 963a2040d134..740b35f73b52 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -38,15 +38,15 @@ let
   ld64 = "${stdenv.cc}/nix-support/dynamic-linker";
   libs = pkgs: lib.makeLibraryPath buildInputs;
 
-  version = "6.00";
-  dl = "0/0100009240/34";
+  version = "6.20";
+  dl = "8/0100007658/47";
   suffix1 = "m17n";
-  suffix2 = "00";
+  suffix2 = "20";
 
   versionNoDots = builtins.replaceStrings [ "." ] [ "" ] version;
   src_canon = fetchurl {
     url = "http://gdlp01.c-wss.com/gds/${dl}/linux-UFRII-drv-v${versionNoDots}-${suffix1}-${suffix2}.tar.gz";
-    hash = "sha256-JQAe/avYG+9TAsH26UGai6u8/upRXwZrGBc/hd4jZe8=";
+    hash = "sha256-6QJaaABubEaERpJxfVGxghB8yIb2pCaQZ6+VoqjmYrk=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ca/canon-cups-ufr2/replace_incorrect_int_with_char.patch b/pkgs/by-name/ca/canon-cups-ufr2/replace_incorrect_int_with_char.patch
index ce21c1d8934b..08593e4b07fc 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/replace_incorrect_int_with_char.patch
+++ b/pkgs/by-name/ca/canon-cups-ufr2/replace_incorrect_int_with_char.patch
@@ -1,5 +1,5 @@
---- ./cnrdrvcups-lb-6.00/cngplp/cngplpmod/execjob.c	2024-01-08 04:18:42.000000000 +0100
-+++ ./cnrdrvcups-lb-6.00/cngplp/cngplpmod/execjob.c	2024-08-06 17:13:52.234522912 +0200
+--- ./cnrdrvcups-lb-6.20/cngplp/cngplpmod/execjob.c	2024-01-08 04:18:42.000000000 +0100
++++ ./cnrdrvcups-lb-6.20/cngplp/cngplpmod/execjob.c	2024-08-06 17:13:52.234522912 +0200
 @@ -1161,7 +1161,7 @@
  			ptr_param += num;
  			list_num += num;
