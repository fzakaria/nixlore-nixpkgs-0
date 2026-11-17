From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups: 2.4.19 -> 2.4.20
Date: Tue, 17 Nov 2026 09:38:18 +0000
Message-ID: <589426.patch.a9ce39d9f069@nixpkgs.nixlore.dev>
In-Reply-To: <589426@nixpkgs.nixlore.dev>
References: <589426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589426/commits/a9ce39d9f0692d851ed933b2ecc26c99e9059361
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenPrinting/cups/releases/tag/v2.4.20

fixes CVE-2026-55480, CVE-2026-61702, CVE-2026-87875, CVE-2026-87876,
CVE-2026-55453, CVE-2026-55467, CVE-2026-105326

The 4 manual added Patches are now included in the updated version from
upstream.
---
 pkgs/by-name/cu/cups/package.nix | 27 +++------------------------
 1 file changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 4b981d44c477..4be7ea67d030 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cups";
-  version = "2.4.19";
+  version = "2.4.20";
 
   src = fetchurl {
     url = "https://github.com/OpenPrinting/cups/releases/download/v${finalAttrs.version}/cups-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-ggmEsSpn+YcFeFquLdE0f+CsCXgoAB1Fg/9kV0rtY4k=";
+    hash = "sha256-q02c1/PlgGAJHSsklyIj1kAWdfEcSbZav09u8x3qIv8=";
   };
 
   __structuredAttrs = true;
@@ -44,28 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2026-87875.patch";
-      url = "https://github.com/OpenPrinting/cups/commit/2b1dc178a2d2325135b855142e384f4e8c42d8e4.patch";
-      excludes = [ "CHANGES.md" ];
-      hash = "sha256-WHw/UWyUuYEBC6TRADpw+BBCaCts9Nd0jS9qsQHTBMo=";
-    })
-    (fetchpatch {
-      url = "https://github.com/OpenPrinting/cups/commit/76b515154ce6264dae6d7cc44915d85e0e5fa0f4.patch";
-      hash = "sha256-KtwcB4KrFmsLbtAz6u593qxbnozW2Vb/I9yX36gZTd0=";
-    })
-    (fetchpatch {
-      url = "https://github.com/OpenPrinting/cups/commit/526adb34fe87f7f0cf5f63ae26751c1afa36a5d6.patch";
-      hash = "sha256-Pg2xbCXalbvDvv5iI19MrjpOTW03XLKfEHN+lhImG1U=";
-    })
-    (fetchpatch {
-      name = "CVE-2026-87876.patch";
-      url = "https://github.com/OpenPrinting/cups/commit/88e67c00c130a45f3a1edf36686f7a0b2982fef8.patch";
-      excludes = [ "CHANGES.md" ];
-      hash = "sha256-gohcRO93JE2ldF5uPbR0re9NYxb13AeVn4b/qYsQGaE=";
-    })
-  ];
+  patches = [ ];
 
   postPatch = ''
     substituteInPlace cups/testfile.c \
