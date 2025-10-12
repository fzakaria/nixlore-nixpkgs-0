From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: build using perl from host pkgs
Date: Sun, 12 Oct 2025 16:10:11 +0000
Message-ID: <451384.patch.c02f5a70f556@nixpkgs.nixlore.dev>
In-Reply-To: <451384@nixpkgs.nixlore.dev>
References: <451384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451384/commits/c02f5a70f556be62a2c7fb31185d5aca5b152b4c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test suite depends on perl being linked to the same flavor of libc as
the tested openssl binaries because some test cases compare libc error
strings from openssl with those returned by strerror() as executed by
the perl build.
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index b3a5a654494d..2923ffe12558 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
+  pkgs,
   stdenv,
   fetchurl,
   buildPackages,
-  perl,
   coreutils,
   writeShellScript,
   makeBinaryWrapper,
@@ -111,7 +111,7 @@ let
 
       nativeBuildInputs =
         lib.optional (!stdenv.hostPlatform.isWindows) makeBinaryWrapper
-        ++ [ perl ]
+        ++ [ (pkgs.perl.override { inherit fetchurl; }) ]
         ++ lib.optionals static [ removeReferencesTo ];
       buildInputs = lib.optional withCryptodev cryptodev ++ lib.optional withZlib zlib;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1220b992d3c..6eaaa1987d55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -618,7 +618,6 @@ with pkgs;
               };
               inherit perl;
             };
-            inherit perl;
           };
           libssh2 = buildPackages.libssh2.override {
             fetchurl = stdenv.fetchurlBoot;
