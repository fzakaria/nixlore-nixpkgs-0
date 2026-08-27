From: "Dennis Eriksen" <d@ennis.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] file-rename: remove obsolete Darwin workarounds
Date: Thu, 27 Aug 2026 12:32:19 +0000
Message-ID: <557035.patch.60ed7684a8d3@nixpkgs.nixlore.dev>
In-Reply-To: <557035@nixpkgs.nixlore.dev>
References: <557035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557035/commits/60ed7684a8d39dbecac520ebf810d01a9eac3d47
X-GitHub-Login: dennisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 pkgs/by-name/fi/file-rename/package.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/by-name/fi/file-rename/package.nix b/pkgs/by-name/fi/file-rename/package.nix
index f173eabb067f..fb5051ef3594 100644
--- a/pkgs/by-name/fi/file-rename/package.nix
+++ b/pkgs/by-name/fi/file-rename/package.nix
@@ -1,8 +1,6 @@
 {
   lib,
-  stdenv,
   fetchurl,
-  perl,
   perlPackages,
 }:
 
@@ -15,19 +13,6 @@ perlPackages.buildPerlPackage {
     sha256 = "1cf6xx2hiy1xalp35fh8g73j67r0w0g66jpcbc6971x9jbm7bvjy";
   };
 
-  # Fix an incorrect platform test that misidentifies Darwin as Windows
-  postPatch = ''
-    substituteInPlace Makefile.PL \
-      --replace '/win/i' '/MSWin32/'
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/rename \
-      --replace "#!${perl}/bin/perl" "#!${perl}/bin/perl -I $out/${perl.libPrefix}"
-  '';
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   meta = {
     description = "Perl extension for renaming multiple files";
     license = lib.licenses.artistic1;
