From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: Disable gnutls for userOnly for smaller binaries and work around link error
Date: Sat, 14 Mar 2026 17:23:48 +0000
Message-ID: <499871.patch.dc00c4937cae@nixpkgs.nixlore.dev>
In-Reply-To: <499871@nixpkgs.nixlore.dev>
References: <499871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499871/commits/dc00c4937cae73421ebf5c88ac7b94dd8fa79643
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly don't know why this is a problem, but apparently statically
linking a "fat" nettle into qemu via gnutls is just too much on aarch64.

Since it worked before without gnutls, let's just disable it for
userOnly for now. AFAICT it's just used for RNG which is really not
worthwhile.
---
 pkgs/by-name/qe/qemu/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 1b544c0dbb9a..67dad8576941 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -178,12 +178,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!userOnly) [ dtc ];
 
-  # gnutls is required for crypto support (luks) in qemu-img
   buildInputs = [
     glib
-    gnutls
-    zlib
   ]
+  ++ lib.optionals (!userOnly) [ gnutls ]
+  ++ [ zlib ]
   ++ lib.optionals (!minimal) [
     dtc
     pixman
@@ -298,7 +297,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--disable-strip" # We'll strip ourselves after separating debug info.
-    "--enable-gnutls" # auto detection only works when building with --enable-system
+
+    # auto detection only works when building with --enable-system
+    # Disable gnutls when userOnly for smaller binaries and work around link error on statically linked aarch64:
+    #   relocation truncated to fit: R_AARCH64_LD64_GOTPAGE_LO15 against symbol `_nettle_aes256_decrypt_arm64' defined in .text section in .../lib/libnettle.a(aes256-decrypt-2.o)
+    # See https://github.com/NixOS/nixpkgs/issues/464805
+    (lib.enableFeature (!userOnly) "gnutls")
+
     (lib.enableFeature enableDocs "docs")
     (lib.enableFeature enableTools "tools")
     "--localstatedir=/var"
