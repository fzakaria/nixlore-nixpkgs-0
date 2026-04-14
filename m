From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pagefind: add enableExtended flag, denote so in pname
Date: Tue, 14 Apr 2026 23:46:33 +0000
Message-ID: <510126.patch.dde7a9a5d1ec@nixpkgs.nixlore.dev>
In-Reply-To: <510126@nixpkgs.nixlore.dev>
References: <510126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510126/commits/dde7a9a5d1ec8ee973321a3ea5d94297c2177b4e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pagefind/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/pagefind/package.nix b/pkgs/by-name/pa/pagefind/package.nix
index e9f205256a5b..e5f2dd68ee9b 100644
--- a/pkgs/by-name/pa/pagefind/package.nix
+++ b/pkgs/by-name/pa/pagefind/package.nix
@@ -14,6 +14,7 @@
   versionCheckHook,
   wasm-bindgen-cli_0_2_117,
   wasm-pack,
+  enableExtended ? true,
 }:
 
 # TODO: package python bindings
@@ -56,7 +57,9 @@ let
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "pagefind";
+  inherit enableExtended;
+
+  pname = "pagefind" + lib.optionalString (finalAttrs.enableExtended) "-extended";
   version = "1.5.2";
 
   src = fetchFromGitHub {
@@ -223,8 +226,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     )
   '';
 
-  # always build extended
-  buildFeatures = [ "extended" ];
+  buildFeatures = lib.optionals finalAttrs.enableExtended [ "extended" ];
 
   doInstallCheck = true;
 
@@ -234,8 +236,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     inherit lindera-srcs;
+    tests.extended = finalAttrs.finalPackage.overrideAttrs {
+      enableExtended = true;
+    };
     tests.non-extended = finalAttrs.finalPackage.overrideAttrs {
-      buildFeatures = [ ];
+      enableExtended = false;
     };
   };
 
