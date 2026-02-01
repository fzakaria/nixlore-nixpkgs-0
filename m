From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuzzel: 1.13.1 -> 1.14.0
Date: Sun, 01 Feb 2026 04:19:24 +0000
Message-ID: <485835.patch.6c99224baa1c@nixpkgs.nixlore.dev>
In-Reply-To: <485835@nixpkgs.nixlore.dev>
References: <485835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485835/commits/6c99224baa1c0d35bd74e9fdefa35857a8892c53
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuzzel/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
index 535feedcc4b7..8f83f6f4b4e5 100644
--- a/pkgs/by-name/fu/fuzzel/package.nix
+++ b/pkgs/by-name/fu/fuzzel/package.nix
@@ -16,9 +16,10 @@
   enableCairo ? true,
   pngSupport ? true,
   svgSupport ? true,
-  svgBackend ? "nanosvg", # alternative: "librsvg"
+  svgBackend ? "resvg", # alternative: "librsvg", "nanosvg"
   # Optional dependencies
   cairo,
+  resvg,
   libpng,
   librsvg,
 }:
@@ -27,13 +28,13 @@ assert (svgSupport && svgBackend == "nanosvg") -> enableCairo;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuzzel";
-  version = "1.13.1";
+  version = "1.14.0";
 
   src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "fuzzel";
     rev = finalAttrs.version;
-    hash = "sha256-JW6MvLXax7taJfBjJjRkEKCczzO4AYsQ47akJK2pkh0=";
+    hash = "sha256-9O6CABh149ZtNu3sEhuycsM7pinVrBzU+rLxCAbxobs=";
   };
 
   depsBuildBuild = [
@@ -58,7 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional enableCairo cairo
   ++ lib.optional pngSupport libpng
-  ++ lib.optional (svgSupport && svgBackend == "librsvg") librsvg;
+  ++ lib.optional (svgSupport && svgBackend == "librsvg") librsvg
+  ++ lib.optional (svgSupport && svgBackend == "resvg") resvg;
 
   mesonBuildType = "release";
 
