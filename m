From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: 12.3.3 -> 12.4.0
Date: Thu, 02 Jul 2026 07:18:31 +0000
Message-ID: <537705.patch.2776b88dcfd2@nixpkgs.nixlore.dev>
In-Reply-To: <537705@nixpkgs.nixlore.dev>
References: <537705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537705/commits/2776b88dcfd25cb617be55f5a75ab34258f95ac1
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Limine-Bootloader/Limine/blob/v12.4.0/ChangeLog
Diff: https://github.com/Limine-Bootloader/Limine/compare/v12.3.3...v12.4.0
---
 pkgs/by-name/li/limine/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 2f1f8fe3e5f1..6f146b41c74f 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -48,26 +48,16 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.3.3";
+  version = "12.4.0";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-8aUp2lzVClyje6WHMTOnuOclhLEn1zMf6U5VTl5gEvc=";
+    hash = "sha256-fDTQuY+WYhyJl5AqP4ZoJ1T7WXgCca35pXHAv/8CjlA=";
   };
 
-  patches = [
-    # Merged upstream in https://github.com/Limine-Bootloader/Limine/pull/599,
-    # remove on the next release.
-    (fetchpatch {
-      name = "align-linux-modules.patch";
-      url = "https://github.com/Limine-Bootloader/Limine/commit/6635ae4ff2321f9a3c85116a57a00e3b6edc100b.patch";
-      hash = "sha256-poAcZND5xwS8npHCytS9lwcQi9oCEcc4bR+6HKVXJ78=";
-    })
-  ];
-
   enableParallelBuilding = true;
 
   hardeningDisable = lib.optionals missingZerocallusedregs [
