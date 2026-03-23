From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lrzip: 0.651 -> 0.660
Date: Mon, 23 Mar 2026 12:08:17 +0000
Message-ID: <502568.patch.f33ad51d9e00@nixpkgs.nixlore.dev>
In-Reply-To: <502568@nixpkgs.nixlore.dev>
References: <502568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502568/commits/f33ad51d9e005ef65c27b1c73aa31fb76a090106
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ckolivas/lrzip/compare/v0.651...v0.660
https://github.com/ckolivas/lrzip/blob/v0.660/WHATS-NEW

Fixes https://github.com/NixOS/nixpkgs/issues/490691 / CVE-2025-15571
Fixes https://github.com/NixOS/nixpkgs/issues/489351 / CVE-2025-15570

(cherry picked from commit 8d8c48a7b72e9150795d56def9fa48bf95bb1f9d)
---
 pkgs/by-name/lr/lrzip/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/lr/lrzip/package.nix b/pkgs/by-name/lr/lrzip/package.nix
index b970e75ac2ce..c18591f746f1 100644
--- a/pkgs/by-name/lr/lrzip/package.nix
+++ b/pkgs/by-name/lr/lrzip/package.nix
@@ -14,26 +14,17 @@
 let
   inherit (stdenv.hostPlatform) isx86;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation(finalAttrs: {
   pname = "lrzip";
-  version = "0.651";
+  version = "0.660";
 
   src = fetchFromGitHub {
     owner = "ckolivas";
     repo = "lrzip";
-    rev = "v${version}";
-    sha256 = "sha256-Mb324ojtLV0S10KhL7Vjf3DhSOtCy1pFMTzvLkTnpXM=";
+    rev = "v${finalAttrs.version}";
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
@@ -58,4 +49,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
-}
+})
