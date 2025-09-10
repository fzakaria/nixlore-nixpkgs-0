From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warzone2100: 4.5.5 -> 4.6.0
Date: Wed, 10 Sep 2025 16:29:01 +0000
Message-ID: <441814.patch.8abab37e4b1f@nixpkgs.nixlore.dev>
In-Reply-To: <441814@nixpkgs.nixlore.dev>
References: <441814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441814/commits/8abab37e4b1fe257b84f78266498d2d2b218401f
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warzone2100/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 3dd785a1f9aa..3de1e3c07d47 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -27,6 +27,8 @@
   vulkan-headers,
   vulkan-loader,
   shaderc,
+  protobuf,
+  libzip,
 
   testers,
   warzone2100,
@@ -47,11 +49,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "4.5.5";
+  version = "4.6.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/warzone2100/releases/${finalAttrs.version}/warzone2100_src.tar.xz";
-    hash = "sha256-B/YbrnIWh+3rYtpId+hQMKA6BTpZPWRRlPxld44EgP8=";
+    hash = "sha256-kL8dfXN6ku6778Yu3M969ZMGSU5sQm6mp1k+MQKSk48=";
   };
 
   buildInputs = [
@@ -69,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     harfbuzz
     sqlite
+    protobuf
+    libzip
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     vulkan-headers
