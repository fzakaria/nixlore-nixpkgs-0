From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: 1.6.1 -> 2.0.0
Date: Fri, 02 Oct 2026 13:17:28 +0000
Message-ID: <569446.patch.94d56ff94bbf@nixpkgs.nixlore.dev>
In-Reply-To: <569446@nixpkgs.nixlore.dev>
References: <569446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569446/commits/94d56ff94bbf02a928c056a3bf5ee5d6cb868c38
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.0.0 is purely a relicense to GPL-2-or-later, it has nothing
else when compared to 1.9.9, so I only link to those changelog/diffs here

Diff: https://github.com/AsahiLinux/m1n1/compare/v1.6.1...v1.9.9

Changelog: https://github.com/AsahiLinux/m1n1/releases/tag/v1.9.9
---
 pkgs/by-name/m1/m1n1/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 7a3a9cc30c0e..385bca6e2f37 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -31,20 +31,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "m1n1";
-  version = "1.6.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "m1n1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Wps/hNIBH6qWr2sX683WyLIPQJmih4ADwQKqqjitDk=";
+    hash = "sha256-h+gRa1Msdbb7CCYWo2Wo5Q1MwPfIXBBBpdAGWLbRDdk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version;
     src = "${finalAttrs.src}/rust";
     sourceRoot = "rust";
-    hash = "sha256-/2JQ31pMHbNjZsIu2RLCWzNul/qzL1O2+XB3qdOEb2U=";
+    hash = "sha256-7G9aTQEiQ8ocsY0gSoBg9A2cusfqR4a1nhFikpWMXAA=";
   };
   cargoRoot = "rust";
 
@@ -131,8 +131,10 @@ stdenv.mkDerivation (finalAttrs: {
       # m1n1 embeds several libraries, all of which cannot be
       # unvendored easily.
 
-      # m1n1, minlzma, musl-libc
-      mit
+      # m1n1
+      gpl2Plus
+      # minlzma: MIT
+      # musl-libc: MIT
       # libfdt: dual BSD2 and GPL-2-or-later
       # tinf: zlib
       # arm-trusted-firmware: BSD3
@@ -140,11 +142,11 @@ stdenv.mkDerivation (finalAttrs: {
       # PDCLib: CC0
       # Source Code Pro: OFL1.1
       # dwc3: BSD3 and GPL-2-or-later
+      mit
       cc0
       ofl
       zlib
       bsd2
-      gpl2Plus
       bsd3
       asl20
     ];
