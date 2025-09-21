From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nchat: add withWhatsApp option
Date: Sun, 21 Sep 2025 20:58:37 +0000
Message-ID: <445063.patch.9dcc878bde76@nixpkgs.nixlore.dev>
In-Reply-To: <445063@nixpkgs.nixlore.dev>
References: <445063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445063/commits/9dcc878bde762e3fd6cbc5e10ac18a3bb384e2cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nchat/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
index 19441701e476..efce66782045 100644
--- a/pkgs/by-name/nc/nchat/package.nix
+++ b/pkgs/by-name/nc/nchat/package.nix
@@ -12,6 +12,7 @@
   cmake,
   gperf,
   nix-update-script,
+  withWhatsApp ? (!stdenv.isDarwin), # macOS 12.0+ required
 }:
 
 let
@@ -89,7 +90,8 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_INSTALL_LIBDIR=lib"
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeBool "HAS_WHATSAPP" withWhatsApp)
   ];
 
   passthru = {
