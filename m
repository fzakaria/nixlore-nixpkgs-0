From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustls-libssl: 0.2.1 -> 0.2.2
Date: Mon, 07 Dec 2026 12:32:30 +0000
Message-ID: <598744.patch.b046fae424fb@nixpkgs.nixlore.dev>
In-Reply-To: <598744@nixpkgs.nixlore.dev>
References: <598744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598744/commits/b046fae424fb61d1eb6f0663b4f94b09fd6dc8ab
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to our aws-lc, use wrapped lld so it correctly lands in the
binaries RPATH.

The NixOS test using nginx built against rustls-libssl currently fails
because of missing QUIC APIs, I'm not entirely sure what to do about that.
Making QUIC conditional for nginx again doesn't feel like a good idea.
---
 pkgs/by-name/ru/rustls-libssl/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ru/rustls-libssl/package.nix b/pkgs/by-name/ru/rustls-libssl/package.nix
index 0cf17ad5e9d0..6f587859bebe 100644
--- a/pkgs/by-name/ru/rustls-libssl/package.nix
+++ b/pkgs/by-name/ru/rustls-libssl/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  aws-lc,
   nixosTests,
 }:
 
@@ -15,25 +16,24 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustls-libssl";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "rustls";
     repo = "rustls-openssl-compat";
     tag = "v/${finalAttrs.version}";
-    hash = "sha256-/QSFrkFVSRBmpXHc80dJFnYwvVYceAFnoCtmAGtnmqo=";
+    hash = "sha256-P9N5+eurRrqkXRmRT66KA4rJFJhvv8rM5C+Q6EiB1mw=";
   };
 
-  # NOTE: No longer necessary in the next release.
-  sourceRoot = "source/rustls-libssl";
-
-  cargoHash = "sha256-eVdcYJnJVduRk3zK9VQ1rE6AwjaXAG1h1g/fVHr4mqQ=";
+  cargoHash = "sha256-dtk1Xuzwj8cQ2CuOMbW6aan3jEogHqt/21osBprA5uc=";
 
   nativeBuildInputs = [
     pkg-config # for openssl-sys
-    llvmPackages.lld # build.rs specifies LLD as linker
+    llvmPackages.bintools # build.rs specifies LLD as linker
   ];
+
   buildInputs = [
+    aws-lc
     openssl
   ];
 
@@ -50,6 +50,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "dev"
   ];
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/lib $dev/lib/pkgconfig
 
     mv target/${target}/release/libssl${libExt} $out/lib/libssl${libExt}.3
@@ -72,6 +74,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       -e "s|${openssl.out}|$out|g" \
       -e "s|${openssl.dev}|$dev|g" \
       $dev/lib/pkgconfig/*.pc
+
+    runHook postInstall
   '';
 
   passthru.tests = nixosTests.rustls-libssl;
