From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcr_4: build with gnutls
Date: Wed, 16 Sep 2026 12:33:20 +0000
Message-ID: <563880.patch.2d08f011a4e7@nixpkgs.nixlore.dev>
In-Reply-To: <563880@nixpkgs.nixlore.dev>
References: <563880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563880/commits/2d08f011a4e74e6203722eb597cfdd8d885cbb72
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcr_4/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcr_4/package.nix b/pkgs/by-name/gc/gcr_4/package.nix
index 229d8e89d4a4..5ab314582b64 100644
--- a/pkgs/by-name/gc/gcr_4/package.nix
+++ b/pkgs/by-name/gc/gcr_4/package.nix
@@ -10,7 +10,7 @@
   gnupg,
   p11-kit,
   glib,
-  libgcrypt,
+  gnutls,
   libtasn1,
   gtk4,
   pango,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libgcrypt
+    gnutls
     libtasn1
     pango
     libsecret
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Dgpg_path=${lib.getBin gnupg}/bin/gpg"
+    "-Dcrypto=gnutls"
     (lib.mesonEnable "systemd" systemdSupport)
     "--cross-file=${
       ini.generate "cross-file.conf" {
