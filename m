From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] refind: fix build with gnu-efi 4
Date: Tue, 07 Apr 2026 03:44:54 +0000
Message-ID: <507470.patch.c3cd65f6b90d@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/c3cd65f6b90dee0e8df9e3e2e4cc3b0f2a4cd531
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refind/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
index eced9eb6dcad..023bf239d5c5 100644
--- a/pkgs/by-name/re/refind/package.nix
+++ b/pkgs/by-name/re/refind/package.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchurl,
-  gnu-efi_3,
+  fetchpatch,
+  gnu-efi,
   nixosTests,
   efibootmgr,
   openssl,
@@ -57,6 +58,16 @@ stdenv.mkDerivation (finalAttrs: {
     # Avoid leaking the build timestamp
     # https://sourceforge.net/p/refind/code/merge-requests/53/
     ./0002-preserve-dates.patch
+
+    # gnu-efi 4 compatibility
+    (fetchpatch {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/refind/-/raw/0.14.2-2/fix-target-option.patch";
+      hash = "sha256-8JxTlgbbgZnXxRrqbPMIBcuT5KEbwXQ8eURKZXeVLU0=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/refind/-/raw/0.14.2-2/gnu-efi-4-compat.patch";
+      hash = "sha256-F37fCfVhLJBQB8HnNYMN4lSA/+wfuRKUgkT8PBSdkOs=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -64,16 +75,16 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
   ];
 
-  buildInputs = [ gnu-efi_3 ];
+  buildInputs = [ gnu-efi ];
 
   hardeningDisable = [ "stackprotector" ];
 
   makeFlags = [
     "prefix="
-    "EFIINC=${gnu-efi_3}/include/efi"
-    "EFILIB=${gnu-efi_3}/lib"
-    "GNUEFILIB=${gnu-efi_3}/lib"
-    "EFICRT0=${gnu-efi_3}/lib"
+    "EFIINC=${gnu-efi}/include/efi"
+    "EFILIB=${gnu-efi}/lib"
+    "GNUEFILIB=${gnu-efi}/lib"
+    "EFICRT0=${gnu-efi}/lib"
     "HOSTARCH=${hostarch}"
     "ARCH=${hostarch}"
   ]
