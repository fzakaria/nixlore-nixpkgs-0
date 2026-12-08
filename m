From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkhash: build with only openssl
Date: Tue, 08 Dec 2026 13:26:32 +0000
Message-ID: <599246.patch.a2a8c201bba9@nixpkgs.nixlore.dev>
In-Reply-To: <599246@nixpkgs.nixlore.dev>
References: <599246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599246/commits/a2a8c201bba9980db9dbc484978a79de90ffa774
X-GitHub-Login: GrimmTheShrimp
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
