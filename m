From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] w3m: make configure flags explicit
Date: Tue, 01 Dec 2026 11:56:17 +0000
Message-ID: <596075.patch.e12b98970688@nixpkgs.nixlore.dev>
In-Reply-To: <596075@nixpkgs.nixlore.dev>
References: <596075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596075/commits/e12b98970688cc886aaab931283447da5ec18121
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Pass --without-ssl and --disable-image when the corresponding features
are disabled. Otherwise configure enables them by default and probes
the build machine (uname, /dev/fb0) to pick image backends.

* Select ncurses and imlib2 explicitly instead of letting configure
guess, and drop the --with-gc/--with-ssl prefixes: they are only used as
fallbacks when the headers and libraries cannot be found, which never
happens since boehmgc and openssl are in buildInputs.
---
 pkgs/by-name/w3/w3m/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index b0044a33dd47..6fe49db881de 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -101,16 +101,21 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/libexec/w3m/w3mimgdisplay $out/bin
   '';
 
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--with-ssl=${openssl.dev}"
-    "--with-gc=${boehmgc.dev}"
-  ]
-  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "ac_cv_func_setpgrp_void=${lib.boolToYesNo (!stdenv.hostPlatform.isBSD)}"
-  ]
-  ++ lib.optional graphicsSupport "--enable-image=${lib.optionalString x11Support "x11,"}fb"
-  ++ lib.optional (graphicsSupport && !x11Support) "--without-x";
+  configureFlags =
+    let
+      imageBackends = [ "fb" ] ++ lib.optional x11Support "x11";
+    in
+    [
+      "--sysconfdir=/etc"
+      "--with-termlib=ncurses"
+      "--with-imagelib=imlib2"
+      (lib.withFeature sslSupport "ssl")
+      (lib.withFeature x11Support "x")
+      (lib.enableFeatureAs graphicsSupport "image" (lib.concatStringsSep "," imageBackends))
+    ]
+    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      "ac_cv_func_setpgrp_void=${lib.boolToYesNo (!stdenv.hostPlatform.isBSD)}"
+    ];
 
   preConfigure = ''
     substituteInPlace ./configure --replace-fail "/lib /usr/lib /usr/local/lib /usr/ucblib /usr/ccslib /usr/ccs/lib /lib64 /usr/lib64" /no-such-path
