From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] gtkhash: build with only openssl
Date: Thu, 10 Dec 2026 17:37:15 +0000
Message-ID: <600436.patch.c2eca21c35b7@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/c2eca21c35b789385f0fe540bb11169cc28439aa
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes little sense to me to link multiple crypto libraries if openssl
covers all useful algorithms by itself already.
---
 pkgs/by-name/gt/gtkhash/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gt/gtkhash/package.nix b/pkgs/by-name/gt/gtkhash/package.nix
index 7fe44f708c6e..3f5e49876cff 100644
--- a/pkgs/by-name/gt/gtkhash/package.nix
+++ b/pkgs/by-name/gt/gtkhash/package.nix
@@ -10,9 +10,7 @@
   gtk3,
   glib,
   openssl,
-  nettle,
   libb2,
-  libgcrypt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,9 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     glib
     openssl
-    nettle
     libb2
-    libgcrypt
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "libcrypto" true)
+    (lib.mesonBool "gcrypt" false)
   ];
 
   strictDeps = true;
