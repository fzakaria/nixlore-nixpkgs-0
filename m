From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] Revert "gnutls: fix cross-compilation failure since 3.8.12"
Date: Fri, 08 May 2026 06:29:29 +0000
Message-ID: <517946.patch.177c8b88a955@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946/commits/177c8b88a955dfde4dd671dfd36f345b5e0bbaac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 34e34f6971444724542f921764a525efd2323bd7.

No longer needed with gnutls 3.8.13.
---
 pkgs/by-name/gn/gnutls/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index aba0f7388bb2..3230a79bbbd3 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -112,13 +112,6 @@ stdenv.mkDerivation rec {
   # https://gitlab.com/gnutls/gnutls/-/issues/1721
   + ''
     sed '2iexit 77' -i tests/system-override-compress-cert.sh
-  ''
-  # Upstream packaging bug: stamp_error_codes is missing from EXTRA_DIST in
-  # the release tarball, causing the build to try regenerating it by compiling
-  # and running `errcodes` — which fails when cross-compiling since the binary
-  # is for the target architecture. https://gitlab.com/gnutls/gnutls/-/issues/1797
-  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    touch doc/stamp_error_codes
   '';
 
   preConfigure = "patchShebangs .";
