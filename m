From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] compsize: 1.5 -> 1.5-unstable-2023-12-24
Date: Tue, 02 Jun 2026 16:45:51 +0000
Message-ID: <527207.patch.34e8e9fce77c@nixpkgs.nixlore.dev>
In-Reply-To: <527207@nixpkgs.nixlore.dev>
References: <527207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527207/commits/34e8e9fce77cdf90f54e6025ce17e0699999bce8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes a few minor fixes and one significant to big-endian platforms
---
 pkgs/by-name/co/compsize/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/compsize/package.nix b/pkgs/by-name/co/compsize/package.nix
index 1f100808d18d..a3689b475144 100644
--- a/pkgs/by-name/co/compsize/package.nix
+++ b/pkgs/by-name/co/compsize/package.nix
@@ -5,15 +5,15 @@
   btrfs-progs,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "compsize";
-  version = "1.5";
+  version = "1.5-unstable-2023-12-24";
 
   src = fetchFromGitHub {
     owner = "kilobyte";
     repo = "compsize";
-    rev = "v${version}";
-    sha256 = "sha256-OX41ChtHX36lVRL7O2gH21Dfw6GPPEClD+yafR/PFm8=";
+    rev = "d79eacf77abe3b799387bb8a4e07a18f1f1031e8";
+    sha256 = "sha256-pwHFllwTznhgZAGtGsULoLLBZlCllGt1eBmUKoJ/2wk=";
   };
 
   patches = [
@@ -26,10 +26,6 @@ stdenv.mkDerivation rec {
     "PREFIX=${placeholder "out"}"
   ];
 
-  preInstall = ''
-    mkdir -p $out/share/man/man8
-  '';
-
   meta = {
     description = "Find compression type/ratio on a file or set of files in the Btrfs filesystem";
     mainProgram = "compsize";
