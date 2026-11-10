From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cashu-cdk: fix build with system aws-lc and zstd
Date: Tue, 10 Nov 2026 15:16:07 +0000
Message-ID: <586179.patch.d0b189a2049a@nixpkgs.nixlore.dev>
In-Reply-To: <586179@nixpkgs.nixlore.dev>
References: <586179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586179/commits/d0b189a2049a5819e542f896b28609b5db7e59bc
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cashu-cdk/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cashu-cdk/package.nix b/pkgs/by-name/ca/cashu-cdk/package.nix
index c61f1f4bfe37..af89e8ea89f6 100644
--- a/pkgs/by-name/ca/cashu-cdk/package.nix
+++ b/pkgs/by-name/ca/cashu-cdk/package.nix
@@ -4,9 +4,11 @@
   fetchFromGitHub,
   pkg-config,
   protobuf,
+  aws-lc,
   openssl,
   sqlite,
   zlib,
+  zstd,
   cacert,
   testers,
   nix-update-script,
@@ -39,9 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     sqlite
     zlib
+    zstd
   ];
 
   nativeCheckInputs = [ cacert ];
