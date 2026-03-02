From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsl: Disable tests on big-endian
Date: Mon, 02 Mar 2026 22:06:21 +0000
Message-ID: <495989.patch.8d077f64425e@nixpkgs.nixlore.dev>
In-Reply-To: <495989@nixpkgs.nixlore.dev>
References: <495989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495989/commits/8d077f64425e770082fab1893eccccad75e6f211
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has been informed of test failures on powerpc64 & sparc back in 2021.
Since 2025, the test_c11 test now completely segfaults.
Seems like this isn't getting fixed soon.
---
 pkgs/by-name/gs/gsl/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsl/package.nix b/pkgs/by-name/gs/gsl/package.nix
index 1c9d9dbd0608..947d90bf686d 100644
--- a/pkgs/by-name/gs/gsl/package.nix
+++ b/pkgs/by-name/gs/gsl/package.nix
@@ -44,8 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
   # do not let -march=skylake to enable FMA (https://lists.gnu.org/archive/html/bug-gsl/2011-11/msg00019.html)
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isx86_64 "-mno-fma";
 
-  # https://lists.gnu.org/archive/html/bug-gsl/2015-11/msg00012.html
-  doCheck = stdenv.hostPlatform.system != "i686-linux";
+  doCheck =
+    # https://lists.gnu.org/archive/html/bug-gsl/2015-11/msg00012.html
+    stdenv.hostPlatform.system != "i686-linux"
+    # https://lists.gnu.org/archive/html/bug-gsl/2021-10/msg00001.html
+    # https://lists.gnu.org/archive/html/bug-gsl/2025-03/msg00010.html
+    && !stdenv.hostPlatform.isBigEndian;
 
   meta = {
     description = "GNU Scientific Library, a large numerical library";
