From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libressl: use the host CA bundle like openssl
Date: Tue, 20 Oct 2026 19:18:29 +0000
Message-ID: <576513.patch.f28e4b68bf17@nixpkgs.nixlore.dev>
In-Reply-To: <576513@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513/commits/f28e4b68bf174604ceda72d63bfdf2453e31396b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OPENSSLDIR was the relative path "etc/ssl". Thus libcrypto (openssl CLI,
SSL_CTX_set_default_verify_paths) looked for "etc/ssl/cert.pem" relative to
the current directory, and libtls used the cacert of the package set.

Set OPENSSLDIR to $out/etc/ssl. Point the default CA file of libcrypto
(X509_CERT_FILE) and libtls (TLS_DEFAULT_CA_FILE) to the path of openssl's
use-etc-ssl-certs patches: /etc/ssl/certs/ca-certificates.crt, or the
bundle of the default profile on Darwin. A CA update of the host now
applies without a rebuild. Remove the vendored $out/etc/ssl/cert.pem.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/li/libressl/default.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 1e654c76d2a1..921b2b39f524 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -3,7 +3,6 @@
   fetchurl,
   lib,
   cmake,
-  cacert,
   fetchpatch,
   buildShared ? !stdenv.hostPlatform.isStatic,
 }:
@@ -11,6 +10,13 @@
 let
   ldLibPathEnvName = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
 
+  # Same paths as openssl's use-etc-ssl-certs patches.
+  hostCaFile =
+    if stdenv.hostPlatform.isDarwin then
+      "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt"
+    else
+      "/etc/ssl/certs/ca-certificates.crt";
+
   generic =
     {
       version,
@@ -40,7 +46,9 @@ let
         # .note.GNU-stack section, and if that section is missing from any object,
         # the linker will make the stack executable.
         "-DCMAKE_C_FLAGS=-DHAVE_GNU_STACK"
-        "-DTLS_DEFAULT_CA_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt"
+        "-DTLS_DEFAULT_CA_FILE=${hostCaFile}"
+        # The default is the relative path "etc/ssl", resolved against the current directory.
+        "-DOPENSSLDIR=${placeholder "out"}/etc/ssl"
       ]
       ++ lib.optional buildShared "-DBUILD_SHARED_LIBS=ON";
 
@@ -56,6 +64,8 @@ let
 
       postPatch = ''
         patchShebangs tests/
+        substituteInPlace crypto/crypto_local.h \
+          --replace-fail 'OPENSSLDIR "/cert.pem"' '"${hostCaFile}"'
       ''
       + postPatch;
 
@@ -93,6 +103,11 @@ let
         "nc"
       ];
 
+      # Unused vendored CA bundle.
+      postInstall = ''
+        rm $out/etc/ssl/cert.pem
+      '';
+
       postFixup = ''
         moveToOutput "bin/nc" "$nc"
         moveToOutput "bin/openssl" "$bin"
@@ -104,9 +119,9 @@ let
       installCheckPhase = ''
         runHook preInstallCheck
 
-        # Check whether the build target actually contains our cacert.
         # A simple binary match for the path is enough.
-        grep "${cacert}/etc/ssl/certs/ca-bundle.crt" $out/lib/*libtls*
+        grep "${hostCaFile}" $out/lib/*libtls*
+        grep "${hostCaFile}" $out/lib/*libcrypto*
 
         runHook postInstallCheck
       '';
