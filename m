From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] regreet: clean up and modernize
Date: Tue, 22 Jul 2025 19:14:09 +0000
Message-ID: <427540.patch.e487dee12f50@nixpkgs.nixlore.dev>
In-Reply-To: <427540@nixpkgs.nixlore.dev>
References: <427540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427540/commits/e487dee12f50ed7ba6337f0d4d03c7c3f22838ce
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- removed `with lib;`
- replaced `rec` with `finalAttrs`
- removed redundant `useFetchCargoVendor`
---
 pkgs/by-name/re/regreet/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
index 0872941b8cb3..580939bfda3e 100644
--- a/pkgs/by-name/re/regreet/package.nix
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -10,14 +10,14 @@
   librsvg,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "regreet";
   version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "rharish101";
     repo = "ReGreet";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-f8Xvno5QqmWz4SUiFYDvs8lFU1ZaqQ8gpTaVzWxW4T8=";
   };
 
@@ -36,12 +36,12 @@ rustPlatform.buildRustPackage rec {
     librsvg
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Clean and customizable greeter for greetd";
     homepage = "https://github.com/rharish101/ReGreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ fufexan ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ fufexan ];
+    platforms = lib.platforms.linux;
     mainProgram = "regreet";
   };
-}
+})
