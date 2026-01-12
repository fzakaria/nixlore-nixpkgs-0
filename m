From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello: re-enable fortify and patch gnulib to fix compile
Date: Mon, 12 Jan 2026 15:38:52 +0000
Message-ID: <479392.patch.de1053724db5@nixpkgs.nixlore.dev>
In-Reply-To: <479392@nixpkgs.nixlore.dev>
References: <479392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479392/commits/de1053724db5708a852af9d04b997102d7839982
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index a789c0a75583..05977b803724 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -7,6 +7,7 @@
   testers,
   versionCheckHook,
   hello,
+  gnulib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WpqZbcKSzCTc9BHO6H6S9qrluNE72caBm0x6nc4IGKs=";
   };
 
+  patches = lib.optional stdenv.hostPlatform.isCygwin gnulib.patches.memcpy-fix-backport-250512;
+
   # The GNU Hello `configure` script detects how to link libiconv but fails to actually make use of that.
   # Unfortunately, this cannot be a patch to `Makefile.am` because `autoreconfHook` causes a gettext
   # infrastructure mismatch error when trying to build `hello`.
@@ -25,12 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = "-liconv";
   };
 
-  # lib/string.h:754:20: error: expected declaration specifiers or '...' before numeric constant
-  # The embedded gnulib is currently broken on cygwin when fortify is enabled.
-  # This can be removed when gnulib is updated with the fix:
-  # https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commitdiff_plain;h=c44fe03b72687c9e913727724c29bdb49c1f86e3
-  hardeningDisable = lib.optional stdenv.hostPlatform.isCygwin "fortify";
-
   doCheck = true;
 
   doInstallCheck = true;
