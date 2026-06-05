From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cromfs: drop
Date: Fri, 05 Jun 2026 13:47:55 +0000
Message-ID: <528432.patch.3f809e62dd34@nixpkgs.nixlore.dev>
In-Reply-To: <528432@nixpkgs.nixlore.dev>
References: <528432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528432/commits/3f809e62dd34874298b956d3bc8846256ba19dfa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last release in 2014 and no FUSE 3.x support
---
 pkgs/by-name/cr/cromfs/package.nix | 44 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/cr/cromfs/package.nix

diff --git a/pkgs/by-name/cr/cromfs/package.nix b/pkgs/by-name/cr/cromfs/package.nix
deleted file mode 100644
index 894893e3c45d..000000000000
--- a/pkgs/by-name/cr/cromfs/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  fuse,
-  perl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cromfs";
-  version = "1.5.10.2";
-
-  src = fetchurl {
-    url = "https://bisqwit.iki.fi/src/arch/cromfs-${finalAttrs.version}.tar.bz2";
-    sha256 = "0xy2x1ws1qqfp7hfj6yzm80zhrxzmhn0w2yns77im1lmd2h18817";
-  };
-
-  postPatch = "patchShebangs configure";
-
-  installPhase = ''
-    install -d $out/bin
-    install cromfs-driver $out/bin
-    install util/cvcromfs $out/bin
-    install util/mkcromfs $out/bin
-    install util/unmkcromfs $out/bin
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    fuse
-    perl
-  ];
-
-  makeFlags = [ "CXXFLAGS=-std=c++03" ];
-
-  meta = {
-    description = "FUSE Compressed ROM filesystem with lzma";
-    homepage = "https://bisqwit.iki.fi/source/cromfs.html";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 461179a42573..73e505529c57 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -568,6 +568,7 @@ mapAliases {
   crispyDoom = throw "'crispyDoom' has been renamed to/replaced by 'crispy-doom'"; # Converted to throw 2025-10-27
   critcl = throw "'critcl' has been renamed to/replaced by 'tclPackages.critcl'"; # Converted to throw 2025-10-27
   criticality-score = throw "'criticality-score' has been removed, as it is unmaintained upstream"; # Added 2026-02-18
+  cromfs = throw "'cromfs' has been removed due to lack of fuse 3 support. You can try replacing it with dwarfs: https://github.com/mhx/dwarfs#with-cromfs"; # Added 2026-06-05
   cromite = throw "'cromite' has been removed from nixpkgs due to it not being maintained"; # Added 2025-06-12
   crossLibcStdenv = throw "'crossLibcStdenv' has been renamed to/replaced by 'stdenvNoLibc'"; # Converted to throw 2025-10-27
   crystal_1_11 = throw "'crystal_1_11' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2025-09-04
