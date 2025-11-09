From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] hop: drop
Date: Sun, 09 Nov 2025 07:54:47 +0000
Message-ID: <459995.patch.a77aa2b0c1c1@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/a77aa2b0c1c1d669ecaf263276bb5a17536b0c1f
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package hasn't been build succesfully since 2024-12.

Co-authored-by: Tom <github@thunze.de>
---
 pkgs/by-name/ho/hop/package.nix | 43 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/ho/hop/package.nix

diff --git a/pkgs/by-name/ho/hop/package.nix b/pkgs/by-name/ho/hop/package.nix
deleted file mode 100644
index cdf9785287e7..000000000000
--- a/pkgs/by-name/ho/hop/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  bigloo,
-}:
-
-# Compute the “release” version of bigloo (before the first dash, if any)
-let
-  bigloo-release =
-    let
-      inherit (lib) head splitString;
-    in
-    head (splitString "-" (builtins.parseDrvName bigloo.name).version);
-in
-
-stdenv.mkDerivation rec {
-  pname = "hop";
-  version = "3.4.4";
-  src = fetchurl {
-    url = "ftp://ftp-sop.inria.fr/indes/fp/Hop/hop-${version}.tar.gz";
-    sha256 = "sha256-GzXh4HC+SFFoUi7SMqu36iYRPAJ6tMnOHd+he6n9k1I=";
-  };
-
-  postPatch = ''
-    substituteInPlace configure --replace "(os-tmp)" '(getenv "TMPDIR")'
-  '';
-
-  buildInputs = [ bigloo ];
-
-  configureFlags = [
-    "--bigloo=${bigloo}/bin/bigloo"
-    "--bigloolibdir=${bigloo}/lib/bigloo/${bigloo-release}/"
-  ];
-
-  meta = with lib; {
-    description = "Multi-tier programming language for the Web 2.0 and the so-called diffuse Web";
-    homepage = "http://hop.inria.fr/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ vbgl ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 61b6b6f12bdd..c22396988d2b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -703,6 +703,7 @@ mapAliases {
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
+  hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
   hostPlatform = warnAlias "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-28
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
