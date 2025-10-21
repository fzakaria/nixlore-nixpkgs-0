From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pounce: replace libressl with libretls
Date: Tue, 21 Oct 2025 22:26:30 +0000
Message-ID: <454372.patch.9270c9cffcc5@nixpkgs.nixlore.dev>
In-Reply-To: <454372@nixpkgs.nixlore.dev>
References: <454372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454372/commits/9270c9cffcc545ee881942ca9e3c824457965b9a
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pounce cannot find the system ca store using latest libressl:

pounce: tls_connect: failed to open CA file 'etc/ssl/cert.pem': No such file or directory

The solution here is the same one taken by the catgirl package, see bcff49197e12abcc40b562a99d8627a5749a6bbe.
---
 pkgs/by-name/po/pounce/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pounce/package.nix b/pkgs/by-name/po/pounce/package.nix
index 426c77dfb57f..c8fd34f67d25 100644
--- a/pkgs/by-name/po/pounce/package.nix
+++ b/pkgs/by-name/po/pounce/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  libressl,
+  libretls,
+  openssl,
   fetchzip,
   pkg-config,
   libxcrypt,
@@ -17,7 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    libressl
+    libretls
+    openssl
     libxcrypt
   ];
 
