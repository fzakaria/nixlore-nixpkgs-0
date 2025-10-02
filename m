From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nghttp3: simplify static conditionals
Date: Thu, 02 Oct 2025 19:05:31 +0000
Message-ID: <448056.patch.30f67da31523@nixpkgs.nixlore.dev>
In-Reply-To: <448056@nixpkgs.nixlore.dev>
References: <448056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448056/commits/30f67da31523894ad850c28baf062f5d0a512ea0
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mass-rebuild cleanup after https://github.com/NixOS/nixpkgs/pull/445602 .
---
 pkgs/by-name/ng/nghttp3/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ng/nghttp3/package.nix b/pkgs/by-name/ng/nghttp3/package.nix
index 9652a25a7ce8..cff35f454d3a 100644
--- a/pkgs/by-name/ng/nghttp3/package.nix
+++ b/pkgs/by-name/ng/nghttp3/package.nix
@@ -23,16 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags =
-    if stdenv.hostPlatform.isStatic then
-      [
-        (lib.cmakeBool "ENABLE_SHARED_LIB" false)
-        (lib.cmakeBool "ENABLE_STATIC_LIB" true)
-      ]
-    else
-      [
-        (lib.cmakeBool "ENABLE_STATIC_LIB" false)
-      ];
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_SHARED_LIB" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "ENABLE_STATIC_LIB" stdenv.hostPlatform.isStatic)
+  ];
 
   doCheck = true;
 
