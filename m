From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] aalib: refactor
Date: Thu, 27 Aug 2026 00:59:22 +0000
Message-ID: <556877.patch.398e3e89fd7b@nixpkgs.nixlore.dev>
In-Reply-To: <556877@nixpkgs.nixlore.dev>
References: <556877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556877/commits/398e3e89fd7bd087de7e60509b9ecdb0106c128d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- move patches directly after src
- move all configureFlags into configureFlags
- move setOutputFlags = false directly above configureFlags
- move buildInputs and env before any phase overrides
---
 pkgs/by-name/aa/aalib/package.nix | 37 ++++++++++++++++---------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 6d7889301b10..10aa94a07654 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -14,6 +14,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+93akjDPbuKk9XBrSxHiGQrkX17aHwQJ3E+Zs14KcO4=";
   };
 
+  patches = [
+    # Fix implicit `int` on `main` error with newer versions of clang
+    ./clang.patch
+    # Fix build against opaque aalib API
+    ./ncurses-6.5.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin.patch ];
+
   outputs = [
     "bin"
     "dev"
@@ -21,25 +29,18 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
     "info"
   ];
-  setOutputFlags = false; # Doesn't support all the flags
 
-  patches = [
-    # Fix implicit `int` on `main` error with newer versions of clang
-    ./clang.patch
-    # Fix build against opaque aalib API
-    ./ncurses-6.5.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin.patch ];
+  buildInputs = [ ncurses ];
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
 
   preConfigure =
     # The configure script does the correct thing when 'system' is already set
     # Export it explicitly in case __structuredAttrs is true.
     ''
       export system
-      appendToVar configureFlags \
-        "--bindir=$bin/bin" \
-        "--includedir=$dev/include" \
-        "--libdir=$out/lib"
     ''
     # There is a check for linux-gnu on POWER that disables shared library creation if /lib/ld.so.1 doesn't exists
     # (which it never does for us), because it assumes that it is then running on / targeting MkLinux, which supposedly
@@ -50,16 +51,16 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail 'powerpc*) dynamic_linker=no ;;' ""
     '';
 
-  buildInputs = [ ncurses ];
-
+  setOutputFlags = false; # Doesn't support all the flags
   configureFlags = [
     "--without-x"
     "--with-ncurses=${ncurses.dev}"
-  ];
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
+    # set output flags manually
+    "--bindir=${placeholder "bin"}/bin"
+    "--includedir=${placeholder "dev"}/include"
+    "--libdir=${placeholder "out"}/lib"
+  ];
 
   postInstall = ''
     mkdir -p $dev/bin
