From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/51] gtkhash: build with only openssl
Date: Mon, 07 Dec 2026 22:57:56 +0000
Message-ID: <598990.patch.019798e64720@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/019798e64720e040d55c90bbbc3961e1ee9e9793
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
