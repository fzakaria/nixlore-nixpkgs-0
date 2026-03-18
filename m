From: "Lukas Rieger" <code@lukasrieger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutls: fix cross-compilation failure since 3.8.12
Date: Wed, 18 Mar 2026 19:39:03 +0000
Message-ID: <501116.patch.a9094c1866e3@nixpkgs.nixlore.dev>
In-Reply-To: <501116@nixpkgs.nixlore.dev>
References: <501116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501116/commits/a9094c1866e346b4db56a904242c2b24535687e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 3.8.12 release tarball is missing `stamp_error_codes` from
EXTRA_DIST, causing the build system to regenerate it by compiling and
running the `errcodes` tool. When cross-compiling, the resulting binary
is for the target architecture and cannot execute on the build host:

  ./errcodes: cannot execute binary file: Exec format error

Touch the stamp file during postPatch when cross-compiling so the build
system skips regeneration.

Upstream bug: https://gitlab.com/gnutls/gnutls/-/issues/1797
Fixes: https://github.com/NixOS/nixpkgs/issues/493526

Workaround suggested by @jackwilsdon in #493526.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
(cherry picked from commit 34e34f6971444724542f921764a525efd2323bd7)
---
 pkgs/development/libraries/gnutls/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 2f3a53bd1327..360e447e2d46 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -109,6 +109,13 @@ stdenv.mkDerivation rec {
   # https://gitlab.com/gnutls/gnutls/-/issues/1721
   + ''
     sed '2iexit 77' -i tests/system-override-compress-cert.sh
+  ''
+  # Upstream packaging bug: stamp_error_codes is missing from EXTRA_DIST in
+  # the release tarball, causing the build to try regenerating it by compiling
+  # and running `errcodes` — which fails when cross-compiling since the binary
+  # is for the target architecture. https://gitlab.com/gnutls/gnutls/-/issues/1797
+  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    touch doc/stamp_error_codes
   '';
 
   preConfigure = "patchShebangs .";
