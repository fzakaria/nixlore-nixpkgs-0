From: "amit" <amit.maish1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] porsmo: removed alsa-lib from darwin version of derivation
Date: Thu, 26 Mar 2026 21:36:03 +0000
Message-ID: <503863.patch.44474dd49c7a@nixpkgs.nixlore.dev>
In-Reply-To: <503863@nixpkgs.nixlore.dev>
References: <503863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503863/commits/44474dd49c7a0885b1c8049527f3c580df720be4
X-GitHub-Login: amitmaish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porsmo/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/porsmo/package.nix b/pkgs/by-name/po/porsmo/package.nix
index 95fbc72a4618..98a15fc2852e 100644
--- a/pkgs/by-name/po/porsmo/package.nix
+++ b/pkgs/by-name/po/porsmo/package.nix
@@ -6,8 +6,8 @@
   alsa-lib,
   testers,
   porsmo,
+  stdenv,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "porsmo";
   version = "0.3.0";
@@ -26,9 +26,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [
-    alsa-lib
-  ];
+  buildInputs =
+    [ ]
+    ++ lib.optionals (stdenv.isLinux) [
+      alsa-lib
+    ];
 
   passthru.tests.version = testers.testVersion {
     package = porsmo;
