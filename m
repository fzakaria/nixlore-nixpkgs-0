From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s2n-tls: build against aws-lc
Date: Wed, 09 Dec 2026 18:39:43 +0000
Message-ID: <599961.patch.610d73f08b29@nixpkgs.nixlore.dev>
In-Reply-To: <599961@nixpkgs.nixlore.dev>
References: <599961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599961/commits/610d73f08b296ae0df7421ebc733b4cfbc9f6aad
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

s2n-tls bundles a Findcrypto.cmake module, which only builds against a
system AWS-LC when `S2N_AWSLC_DIST_PKG` is set in the downstream build.

Our AWS-LC package already ships proper cmake files, so that is not needed.
We instead patch `s2n-config.cmake` to always look up AWS-LC in config mode.
This makes it always use the cmake module from our AWS-LC package
instead of the one from s2n-tls.

s2n-tls only does PQC when linked against aws-lc [1].
It temporarily allows linking openssl 4.0 [2], but
that will be unsupported eventually.

[1] https://github.com/aws/s2n-tls/blob/a57eb3c58afb73ee3d4fda229811f30e8901f183/docs/usage-guide/topics/ch16-post-quantum.md?plain=1#L27
[2] https://github.com/aws/s2n-tls/blob/a57eb3c58afb73ee3d4fda229811f30e8901f183/docs/BUILD.md?plain=1#L148

Co-authored-by: Grimmauld <Grimmauld@grimmauld.de>
---
 pkgs/by-name/s2/s2n-tls/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 4a36940a7f59..f00075bb565e 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  openssl,
+  aws-lc,
   nix,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -30,11 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [ aws-lc ];
 
-  propagatedBuildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
+  propagatedBuildInputs = [ aws-lc ]; # s2n-config has find_dependency(crypto).
 
-  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "S2N_AWSLC_DIST_PKG" true)
+  ];
 
   doCheck = true;
   preCheck = "unset NIX_SSL_CERT_FILE";
@@ -47,6 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace "$f" \
         --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES ""'
     done
+
+    # Force consumers to look up aws-lc in config mode, lookup would fail otherwise
+    substituteInPlace "$dev/lib/s2n/cmake/s2n-config.cmake" \
+      --replace-fail 'find_dependency(crypto)' 'find_dependency(crypto CONFIG)'
   '';
 
   passthru.tests = {
