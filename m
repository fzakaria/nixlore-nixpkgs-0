From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.0-beta.12 -> 1.0.0-rc.1
Date: Sat, 08 Aug 2026 21:59:25 +0000
Message-ID: <550618.patch.3d23cb5d2e8d@nixpkgs.nixlore.dev>
In-Reply-To: <550618@nixpkgs.nixlore.dev>
References: <550618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550618/commits/3d23cb5d2e8df62268e414133d46c4c1777aa455
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rustfs/rustfs/compare/1.0.0-beta.12...1.0.0-rc.1
---
 pkgs/by-name/ru/rustfs/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 326eb00351d6..0d1484495826 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -9,13 +9,14 @@
   rustPlatform,
   protobuf,
   cacert,
+  tzdata,
   nixosTests,
 }:
 
 let
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.17";
+    version = "0.1.20";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -23,13 +24,13 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-t1NYCSdhCYSRjQ/qp+lFP43/N9UXapGiLN7a0gcUaYU=";
+      hash = "sha256-EUyjYPDkHmD8RRmusFnWsWiKbRRSzZ0c4pbMr+2PJdE=";
     };
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       fetcherVersion = 4;
-      hash = "sha256-+U4HRaThEeC6jA6dA4UmhJLvANq0IMySOW5ua9m5Q6A=";
+      hash = "sha256-ox4hKm3f4QVpxfx4g0uNDRY7w6O3L3AVz2nmHhs8UHM=";
     };
 
     nativeBuildInputs = [
@@ -51,14 +52,14 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "rustfs";
-  version = "1.0.0-beta.12";
+  version = "1.0.0-rc.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = version;
-    hash = "sha256-u5DhPg0e42IvP5lNyLVh2kBQLEYQz3J5crnTs8mfFms=";
+    hash = "sha256-iVAIsq/SAabdBjnNYLF7oQRagUILRN5HEUumnVqp1CM=";
   };
 
   postPatch = ''
@@ -66,7 +67,7 @@ rustPlatform.buildRustPackage rec {
     cp -rL ${console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-5QpSWlGN0zV6BW6joRyP+Ly6QEVTkHTJUSBBnyYx+EQ=";
+  cargoHash = "sha256-W6+6Ypw9WTbprQbDVbhdvB+hEW71oPOHYQV5bZKtJhc=";
 
   nativeBuildInputs = [
     protobuf
@@ -77,6 +78,8 @@ rustPlatform.buildRustPackage rec {
     RUSTFLAGS = "--cfg tokio_unstable";
     # reqwest loads CA certs even if not used during tests
     SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+    # jiff needs a time zone database to resolve zones like UTC during tests
+    TZDIR = "${tzdata}/share/zoneinfo";
   };
 
   # Only build the main rustfs binary
