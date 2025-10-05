From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: apply patch for CVE-2025-11230
Date: Sun, 05 Oct 2025 12:43:05 +0000
Message-ID: <448837.patch.caf99aac23a7@nixpkgs.nixlore.dev>
In-Reply-To: <448837@nixpkgs.nixlore.dev>
References: <448837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448837/commits/caf99aac23a733feca0d3bc296bd9a0d3b601eaf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/haproxy/haproxy/commit/06675db4bf234ed17e14305f1d59259d2fe78b06
(cherry picked from commit dc8a6de5e89bb49ce05b74482d0b034dbf5b7fbf)
---
 pkgs/by-name/ha/haproxy/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index 445ecc7eb5e8..a3e856cd1546 100644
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
@@ -42,6 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-o5UmRO+TmzYmDZHYGjNWNqqbRFcrTLi2ABJy+IVFxmY=";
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
