From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libp11: set p11-kit proxy as default PKCS#11 module
Date: Sat, 08 Aug 2026 23:54:16 +0000
Message-ID: <550646.patch.c7968e66ccc1@nixpkgs.nixlore.dev>
In-Reply-To: <550646@nixpkgs.nixlore.dev>
References: <550646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550646/commits/c7968e66ccc13758495b21df33962df212c14790
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libp11/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libp11/package.nix b/pkgs/by-name/li/libp11/package.nix
index 521534fecd92..3f16204b2c29 100644
--- a/pkgs/by-name/li/libp11/package.nix
+++ b/pkgs/by-name/li/libp11/package.nix
@@ -6,6 +6,7 @@
   libtool,
   pkg-config,
   openssl,
+  p11-kit,
 }:
 
 stdenv.mkDerivation rec {
@@ -22,6 +23,12 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-enginesdir=${placeholder "out"}/lib/engines"
     "--with-modulesdir=${placeholder "out"}/lib/ossl-module"
+    # Without a default module, the pkcs11 engine/provider is useless unless the
+    # application explicitly configures a PKCS#11 module path, which most don't
+    # (e.g. wpa_supplicant with EAP-TLS client certificates on a smartcard/TPM).
+    # Upstream defaults to the p11-kit proxy, which in turn loads the modules
+    # configured system-wide; it is only skipped when p11-kit is not found.
+    "--with-pkcs11-module=${lib.getLib p11-kit}/lib/p11-kit-proxy.so"
   ];
 
   nativeBuildInputs = [
