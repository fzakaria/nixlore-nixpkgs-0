From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ndpi: 5.0 -> 6.0
Date: Tue, 22 Sep 2026 17:37:12 +0000
Message-ID: <565944.patch.f27e8695dc78@nixpkgs.nixlore.dev>
In-Reply-To: <565944@nixpkgs.nixlore.dev>
References: <565944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565944/commits/f27e8695dc78f3c803d71355d75db593677639ea
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/ntop/nDPI/releases/tag/6.0

Explicitly build the static library, to have the same library output as
before, or else we break ntopng.
---
 pkgs/by-name/nd/ndpi/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nd/ndpi/package.nix b/pkgs/by-name/nd/ndpi/package.nix
index 4d463c63684d..22dcc27f5fe3 100644
--- a/pkgs/by-name/nd/ndpi/package.nix
+++ b/pkgs/by-name/nd/ndpi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ndpi";
-  version = "5.0";
+  version = "6.0";
 
   src = fetchFromGitHub {
     owner = "ntop";
     repo = "nDPI";
     tag = finalAttrs.version;
-    hash = "sha256-Elnj6qDuT8UWDxmasiHOt5DxC7GcH5zgrp3J3LYcl0c=";
+    hash = "sha256-C6SNdXGaKu2MHDK2eA8bA/2yRzDQt8jZWsbPfJzRg2g=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
   ];
 
+  configureFlags = [
+    "--enable-static"
+  ];
+
   meta = {
     description = "Library for deep-packet inspection";
     longDescription = ''
