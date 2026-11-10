From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ares-rs: fix tests with system zstd
Date: Tue, 10 Nov 2026 20:39:51 +0000
Message-ID: <586379.patch.2ea258dd7d87@nixpkgs.nixlore.dev>
In-Reply-To: <586379@nixpkgs.nixlore.dev>
References: <586379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586379/commits/2ea258dd7d87ea2a32b138697ac7b0aad1ce0457
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ares-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ar/ares-rs/package.nix b/pkgs/by-name/ar/ares-rs/package.nix
index 8eae37d5a066..9bd687b26b61 100644
--- a/pkgs/by-name/ar/ares-rs/package.nix
+++ b/pkgs/by-name/ar/ares-rs/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
+  checkInputs = [ zstd ];
+
   env = {
     OPENSSL_NO_VENDOR = true;
   };
