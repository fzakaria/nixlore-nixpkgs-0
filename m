From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quickjs: 2025-09-13-2 -> 2026-06-04, unmark as insecure
Date: Mon, 27 Jul 2026 19:04:18 +0000
Message-ID: <546391.patch.b61c76500e32@nixpkgs.nixlore.dev>
In-Reply-To: <546391@nixpkgs.nixlore.dev>
References: <546391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546391/commits/b61c76500e32444782d7dc56568a9561edb6dc6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2026-1144 and CVE-2026-1144 were addressed in this release:
https://github.com/bellard/quickjs/pull/483#issuecomment-4103524255

CVE-2026-3979 (use-after-free in js_iterator_concat_return) affected
a past version of quickjs-ng/quickjs, not bellard/quickjs.

(cherry picked from commit 7cc27bdfa5b8e51717f66ade7fa901c13f1b716b)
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
