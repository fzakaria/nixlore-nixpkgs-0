From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lrzip: 0.651 -> 0.660
Date: Fri, 27 Feb 2026 13:44:45 +0000
Message-ID: <494823.patch.8d8c48a7b72e@nixpkgs.nixlore.dev>
In-Reply-To: <494823@nixpkgs.nixlore.dev>
References: <494823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494823/commits/8d8c48a7b72e9150795d56def9fa48bf95bb1f9d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ckolivas/lrzip/compare/v0.651...v0.660
https://github.com/ckolivas/lrzip/blob/v0.660/WHATS-NEW

Fixes https://github.com/NixOS/nixpkgs/issues/490691 / CVE-2025-15571
Fixes https://github.com/NixOS/nixpkgs/issues/489351 / CVE-2025-15570
---
 pkgs/by-name/lr/lrzip/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/lr/lrzip/package.nix b/pkgs/by-name/lr/lrzip/package.nix
index c1bf65572123..8a535bc5c4b9 100644
--- a/pkgs/by-name/lr/lrzip/package.nix
+++ b/pkgs/by-name/lr/lrzip/package.nix
@@ -16,24 +16,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lrzip";
-  version = "0.651";
+  version = "0.660";
 
   src = fetchFromGitHub {
     owner = "ckolivas";
     repo = "lrzip";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Mb324ojtLV0S10KhL7Vjf3DhSOtCy1pFMTzvLkTnpXM=";
+    hash = "sha256-6nNGmruJBim34EqbgJ+hnLTfylEz6t6jLh3O9RcUY34=";
   };
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Building the ASM/x86 directory creates an empty archive,
-    # which fails on darwin, so remove it
-    # https://github.com/ckolivas/lrzip/issues/193
-    # https://github.com/Homebrew/homebrew-core/pull/85360
-    substituteInPlace lzma/Makefile.am --replace "SUBDIRS = C ASM/x86" "SUBDIRS = C"
-    substituteInPlace configure.ac --replace "-f elf64" "-f macho64"
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
     perl
