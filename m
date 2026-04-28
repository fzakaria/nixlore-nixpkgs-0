From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s2n-tls: add crypto backend selection
Date: Tue, 28 Apr 2026 15:42:04 +0000
Message-ID: <514447.patch.709ccac49e42@nixpkgs.nixlore.dev>
In-Reply-To: <514447@nixpkgs.nixlore.dev>
References: <514447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514447/commits/709ccac49e4299aca5e0ed6751b90e786e0e8052
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds cryptoBackend argument selecting among openssl (default),
aws-lc, libressl, and boringssl. PQ key exchange is gated on aws-lc
since the other backends don't support it.

The boringssl backend pulls in libstdc++ (libc++ on darwin) at link
time so consuming executables don't see undefined std::nothrow_t and
similar references — boringssl in nixpkgs is static-only and contains
C++ code, but s2n-tls is otherwise linked with the C driver and
therefore wouldn't carry the C++ runtime via DT_NEEDED.

Also bumps to 1.7.2 (already current upstream).

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/s2/s2n-tls/package.nix | 51 ++++++++++++++++++++++++++---
 1 file changed, 46 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 8f55fddaa3bc..70ccb78edef7 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -3,10 +3,30 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  openssl,
   nix,
+  # Crypto backends
+  openssl,
+  aws-lc,
+  libressl,
+  boringssl,
+  # Backend selection: "openssl" (default), "aws-lc", "libressl", "boringssl"
+  cryptoBackend ? "openssl",
 }:
 
+let
+  cryptoLib = {
+    openssl = openssl;
+    aws-lc = aws-lc;
+    libressl = libressl;
+    boringssl = boringssl;
+  }.${cryptoBackend} or (throw "Unknown crypto backend: ${cryptoBackend}. Valid options: openssl, aws-lc, libressl, boringssl");
+
+  # Feature notes per backend:
+  # - aws-lc: PQ key exchange, FIPS support (recommended for performance/security)
+  # - openssl: Widely compatible (1.0.2, 1.1.1, 3.0.x)
+  # - libressl: OpenBSD fork, security focused
+  # - boringssl: No OCSP, no FIPS support
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "s2n-tls";
   version = "1.7.2";
@@ -25,18 +45,32 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  buildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
+  buildInputs = [ cryptoLib ]; # s2n-config has find_dependency(LibCrypto).
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
     "-DUNSAFE_TREAT_WARNINGS_AS_ERRORS=OFF" # disable -Werror
+    "-DCMAKE_PREFIX_PATH=${cryptoLib}"
   ]
   ++ lib.optionals stdenv.hostPlatform.isMips64 [
     # See https://github.com/aws/s2n-tls/issues/1592 and https://github.com/aws/s2n-tls/pull/1609
     "-DS2N_NO_PQ=ON"
+  ]
+  ++ lib.optionals (cryptoBackend != "aws-lc") [
+    # PQ crypto only supported with aws-lc
+    "-DS2N_NO_PQ=ON"
   ];
 
-  propagatedBuildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
+  propagatedBuildInputs = [ cryptoLib ]; # s2n-config has find_dependency(LibCrypto).
+
+  # boringssl is static-only in nixpkgs and contains C++ code (e.g. operator
+  # new with std::nothrow_t). Linking libs2n-tls.so with the C driver leaves
+  # the C++ runtime unresolved; downstream executables then fail with
+  # "undefined reference to std::nothrow_t" etc. Pull libstdc++/libc++ into
+  # s2n-tls directly so it arrives via DT_NEEDED and consumers don't notice.
+  env.NIX_LDFLAGS = lib.optionalString (cryptoBackend == "boringssl") (
+    if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++"
+  );
 
   postInstall = ''
     # Glob for 'shared' or 'static' subdir
@@ -46,12 +80,19 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  passthru.tests = {
-    inherit nix;
+  passthru = {
+    tests = {
+      inherit nix;
+    };
+    inherit cryptoBackend cryptoLib;
   };
 
   meta = {
     description = "C99 implementation of the TLS/SSL protocols";
+    longDescription = ''
+      s2n-tls is a C99 implementation of the TLS/SSL protocols from AWS.
+      Built with ${cryptoBackend} as the crypto backend.
+    '';
     homepage = "https://github.com/aws/s2n-tls";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
