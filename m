From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: apply patch for CVE-2025-11230
Date: Sat, 04 Oct 2025 14:02:26 +0000
Message-ID: <448541.patch.dc8a6de5e89b@nixpkgs.nixlore.dev>
In-Reply-To: <448541@nixpkgs.nixlore.dev>
References: <448541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448541/commits/dc8a6de5e89bb49ce05b74482d0b034dbf5b7fbf
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/haproxy/haproxy/commit/06675db4bf234ed17e14305f1d59259d2fe78b06
---
 pkgs/by-name/ha/haproxy/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index 176ac5855649..ee6d36b21cc2 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -6,6 +6,7 @@
   stdenv,
   lib,
   fetchurl,
+  fetchpatch,
   nixosTests,
   zlib,
   libxcrypt,
@@ -49,6 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dzFqPhtsOSRbwR71j01trdBjwBTBuuyPDYF5jFGeBys=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2025-11230.patch";
+      url = "https://github.com/haproxy/haproxy/commit/06675db4bf234ed17e14305f1d59259d2fe78b06.patch";
+      hash = "sha256-ULHN2gj4TZHUEDIJ6FAaRoyth/wz4VhXOf6maFfkhJA=";
+    })
+  ];
+
   buildInputs = [
     sslPkg
     zlib
