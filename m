From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-efi: 4.0.2 -> 4.0.4
Date: Fri, 11 Dec 2026 09:27:40 +0000
Message-ID: <600702.patch.67a68464526b@nixpkgs.nixlore.dev>
In-Reply-To: <600702@nixpkgs.nixlore.dev>
References: <600702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600702/commits/67a68464526baaada167c969fce11215fa9663e8
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-efi/package.nix  | 4 ++--
 pkgs/by-name/sy/syslinux/package.nix | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
index 4b32b3be8ecd..fdbdbf9e0566 100644
--- a/pkgs/by-name/gn/gnu-efi/package.nix
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -13,13 +13,13 @@ assert lib.assertMsg stdenv.hostPlatform.isEfi "gnu-efi may only be built for EF
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnu-efi";
-  version = "4.0.2";
+  version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "ncroxon";
     repo = "gnu-efi";
     tag = finalAttrs.version;
-    hash = "sha256-oIj0aNY4xU5OcO69TTjh5FcWzzkFd6jbenwzVvTXjqo=";
+    hash = "sha256-d0ndzFxhpxa6tqX9211y3mI4OFg7JZUvuCzGiPuhEAo=";
   };
 
   buildInputs = [ pciutils ];
diff --git a/pkgs/by-name/sy/syslinux/package.nix b/pkgs/by-name/sy/syslinux/package.nix
index 6d8b5576a88a..d0d117707ab3 100644
--- a/pkgs/by-name/sy/syslinux/package.nix
+++ b/pkgs/by-name/sy/syslinux/package.nix
@@ -64,6 +64,10 @@ stdenv.mkDerivation {
     # fix tests
     substituteInPlace tests/unittest/include/unittest/unittest.h \
       --replace-fail /usr/include/ ""
+
+    # gnu-efi 4.0.4 renamed setjmp/longjmp symbols to base_setjmp/base_longjmp
+    substituteInPlace efi/Makefile \
+      --replace-fail "-zmuldefs" "-zmuldefs --defsym=setjmp=base_setjmp --defsym=longjmp=base_longjmp"
   '';
 
   nativeBuildInputs = [
