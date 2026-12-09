From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnu-efi: enable structuredAttrs
Date: Wed, 09 Dec 2026 22:14:18 +0000
Message-ID: <600052.patch.59ca21d63dc0@nixpkgs.nixlore.dev>
In-Reply-To: <600052@nixpkgs.nixlore.dev>
References: <600052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600052/commits/59ca21d63dc0e2e31c29a33ed07e3415ded885e1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-efi/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
index 9ed5e1ebc850..35cb346db6ae 100644
--- a/pkgs/by-name/gn/gnu-efi/package.nix
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "stackprotector" ];
 
   makeFlags = [
-    "PREFIX=\${out}"
+    "PREFIX=$(out)"
     "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc"
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
   ];
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
       ;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "GNU EFI development toolchain";
     homepage = "https://github.com/ncroxon/gnu-efi";
