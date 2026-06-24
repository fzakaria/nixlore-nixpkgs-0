From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: apply patches for CVE-2026-55203 and CVE-2026-55204
Date: Wed, 24 Jun 2026 12:40:09 +0000
Message-ID: <534926.patch.2b3ae7d0aa6b@nixpkgs.nixlore.dev>
In-Reply-To: <534926@nixpkgs.nixlore.dev>
References: <534926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534926/commits/2b3ae7d0aa6b31a73268a48b8873dde1e27fc439
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haproxy/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index ccbdec377049..e4b89b128638 100644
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
@@ -40,6 +41,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kpj1ZcKpuopOf4nFS+LF0/2WC1swTrVRXhXSnSwV1Pc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-55203.patch";
+      url = "https://github.com/haproxy/haproxy/commit/5985276735777634d8c85f1d73bb7764aab0d6dd.patch";
+      hash = "sha256-l6wOGcvw1p6/zY3l8DCcUeAk17ekDGxJBxMcUNOTViQ=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-55204.patch";
+      url = "https://github.com/haproxy/haproxy/commit/9a6d1fe3f00d86ab4ea6ea6ea0a5d48fc058a513.patch";
+      hash = "sha256-+VU92NUQuHifakCl8osfNLhQRnpkaSmsUDe4D5crP60=";
+    })
+  ];
+
   buildInputs = [
     sslPkg
     zlib
