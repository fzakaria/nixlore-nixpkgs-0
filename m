From: "Nathaniel Wesley Filardo" <nwfilardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: fix rust cross-compilation
Date: Thu, 26 Feb 2026 16:36:57 +0000
Message-ID: <494424.patch.ce7d77de5167@nixpkgs.nixlore.dev>
In-Reply-To: <494424@nixpkgs.nixlore.dev>
References: <494424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494424/commits/ce7d77de516795dab77fa82c021e02d18276e8b0
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... while trying to avoid triggering rebuilds in the non-cross case.

It feels like there is surely a better way to do this?
---
 pkgs/by-name/gi/git/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 0706590fe968..671100e76947 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -166,6 +166,11 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace "$x" \
         --subst-var-by ssh "${openssh}/bin/ssh"
     done
+  ''
+  + lib.optionalString (rustSupport && (stdenv.buildPlatform != stdenv.hostPlatform)) ''
+    substituteInPlace Makefile \
+      --replace-fail "RUST_TARGET_DIR = target/" \
+                     "RUST_TARGET_DIR = target/${stdenv.hostPlatform.rust.rustcTargetSpec}/"
   '';
 
   nativeBuildInputs = [
@@ -207,10 +212,16 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
   ];
 
-  # required to support pthread_cancel()
-  env.NIX_LDFLAGS =
-    lib.optionalString (stdenv.cc.isGNU && stdenv.hostPlatform.libc == "glibc") "-lgcc_s"
-    + lib.optionalString (stdenv.hostPlatform.isFreeBSD) "-lthr";
+  env = {
+    # required to support pthread_cancel()
+    NIX_LDFLAGS =
+      lib.optionalString (stdenv.cc.isGNU && stdenv.hostPlatform.libc == "glibc") "-lgcc_s"
+      + lib.optionalString (stdenv.hostPlatform.isFreeBSD) "-lthr";
+  }
+  // lib.attrsets.optionalAttrs (rustSupport && (stdenv.buildPlatform != stdenv.hostPlatform)) {
+    # Rust cross-compilation
+    CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
+  };
 
   configureFlags = [
     "ac_cv_prog_CURL_CONFIG=${lib.getDev curl}/bin/curl-config"
