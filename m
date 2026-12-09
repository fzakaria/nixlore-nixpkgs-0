From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s2n-tls: build against aws-lc
Date: Wed, 09 Dec 2026 10:40:20 +0000
Message-ID: <599779.patch.ee388a29ee5a@nixpkgs.nixlore.dev>
In-Reply-To: <599779@nixpkgs.nixlore.dev>
References: <599779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599779/commits/ee388a29ee5a528995610f8c411dc72580007657
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

s2n-tls only does PQC when linked against aws-lc [1].
It temporarily allows linking openssl 4.0 [2], but
that will be unsupported eventually.

[1] https://github.com/aws/s2n-tls/blob/a57eb3c58afb73ee3d4fda229811f30e8901f183/docs/usage-guide/topics/ch16-post-quantum.md?plain=1#L27
[2] https://github.com/aws/s2n-tls/blob/a57eb3c58afb73ee3d4fda229811f30e8901f183/docs/BUILD.md?plain=1#L148
---
 pkgs/by-name/s2/s2n-tls/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 80a880dc26b8..3cd247798c91 100644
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
@@ -30,11 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  buildInputs = [ openssl ];
+  propagatedBuildInputs = [ aws-lc ]; # s2n-config has find_dependency(LibCrypto).
 
-  propagatedBuildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
-
-  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.hasSharedLibraries)
+    (lib.cmakeBool "S2N_AWSLC_DIST_PKG" true)
+  ];
 
   doCheck = true;
   preCheck = "unset NIX_SSL_CERT_FILE";
