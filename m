From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: 202608 -> 202611
Date: Sat, 28 Nov 2026 22:06:15 +0000
Message-ID: <594740.patch.c2df9ed74ed3@nixpkgs.nixlore.dev>
In-Reply-To: <594740@nixpkgs.nixlore.dev>
References: <594740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594740/commits/c2df9ed74ed312de7a4afa9e8b6660d64e5e593b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tianocore/edk2/releases/tag/edk2-stable202611
(cherry picked from commit 041e348120bae65458ff11afa7c569245b9a78f7)
---
 pkgs/by-name/ed/edk2/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index cbfe3428390e..698bcce5870e 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -38,14 +38,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edk2";
-  version = "202608";
+  version = "202611";
 
   srcWithVendoring = fetchFromGitHub {
     owner = "tianocore";
     repo = "edk2";
     tag = "edk2-stable${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-LRq5SGAcqMl9PlSaV/Q2qE1HLMXHghozwgZP4A3FCts=";
+    hash = "sha256-hPjDKOz02DYNYTAxA4qkTVQDK1wztn67e0fkj0tjE+g=";
   };
 
   src = applyPatches {
@@ -54,11 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     patches = [
       ./fix-cross-compilation-antlr-dlg.patch
-      (fetchpatch {
-        url = "https://github.com/tianocore/edk2/pull/13302.patch";
-        name = "GHSA-99cj-7hg9-mp4m_CVE-2026-97631.patch";
-        hash = "sha256-Hec2ei9mFOYXuleeoOYahv7ibbaTOD5LdW2V53lacQc=";
-      })
     ];
 
     postPatch = ''
