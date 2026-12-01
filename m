From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] w3m: drop obsolete build workarounds
Date: Tue, 01 Dec 2026 11:56:16 +0000
Message-ID: <596075.patch.a7ca98f11ae1@nixpkgs.nixlore.dev>
In-Reply-To: <596075@nixpkgs.nixlore.dev>
References: <596075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596075/commits/a7ca98f11ae1da3e0fe021c898c370af08ba6a31
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* 0.5.6 now builds fine in C23 mode and format hardening enabled.
* Remove redundant linking w3mimgdisplay against libX11
---
 pkgs/by-name/w3/w3m/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 54d2e385ab80..b0044a33dd47 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -65,10 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     # the correct paths.
     PERL = "${perl}/bin/perl";
     MAN = "${man}/bin/man";
-
-    # for w3mimgdisplay
-    # see: https://bbs.archlinux.org/viewtopic.php?id=196093
-    LIBS = lib.optionalString x11Support "-lX11";
   };
 
   makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
@@ -105,15 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/libexec/w3m/w3mimgdisplay $out/bin
   '';
 
-  hardeningDisable = [ "format" ];
-
   configureFlags = [
     "--sysconfdir=/etc"
     "--with-ssl=${openssl.dev}"
     "--with-gc=${boehmgc.dev}"
-    # The code won't compile in c23 mode.
-    # https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
-    "CFLAGS=-std=gnu17"
   ]
   ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "ac_cv_func_setpgrp_void=${lib.boolToYesNo (!stdenv.hostPlatform.isBSD)}"
