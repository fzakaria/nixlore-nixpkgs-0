From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quickjs: 2025-09-13-2 -> 2026-06-04, unmark as insecure
Date: Thu, 23 Jul 2026 22:28:11 +0000
Message-ID: <545059.patch.7cc27bdfa5b8@nixpkgs.nixlore.dev>
In-Reply-To: <545059@nixpkgs.nixlore.dev>
References: <545059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545059/commits/7cc27bdfa5b8e51717f66ade7fa901c13f1b716b
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2026-1144 and CVE-2026-1144 were addressed in this release:
https://github.com/bellard/quickjs/pull/483#issuecomment-4103524255

CVE-2026-3979 (use-after-free in js_iterator_concat_return) affected
a past version of quickjs-ng/quickjs, not bellard/quickjs.
---
 pkgs/by-name/qu/quickjs/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qu/quickjs/package.nix b/pkgs/by-name/qu/quickjs/package.nix
index 344f873f03b3..6bad55b66e82 100644
--- a/pkgs/by-name/qu/quickjs/package.nix
+++ b/pkgs/by-name/qu/quickjs/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quickjs";
-  version = "2025-09-13-2";
+  version = "2026-06-04";
 
   src = fetchurl {
     url = "https://bellard.org/quickjs/quickjs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-mWxrUBj8lVrU0GQm0OnLcTaFoAyCWqXAQYvVP334sLQ=";
+    hash = "sha256-s3boObMil4MT2Sn9IGY7EbpYt131pGwSbdGeovpwrSo=";
   };
 
   outputs = [
@@ -121,11 +121,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     mainProgram = "qjs";
     platforms = lib.platforms.all;
-    # Pending upstream fix: https://github.com/bellard/quickjs/pull/483
-    knownVulnerabilities = [
-      "CVE-2026-1144"
-      "CVE-2026-1145"
-      "CVE-2026-3979"
-    ];
   };
 })
