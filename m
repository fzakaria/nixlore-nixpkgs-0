From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] sqlcipher: iOS cross-compilation support
Date: Tue, 21 Apr 2026 14:27:34 +0000
Message-ID: <512100.patch.877576c77353@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/877576c77353b84f8377cddcdded96779b08d5f1
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh autosetup config.{sub,guess}, stub system(3) call sites, drop
readline/TCL for cross builds, fix .so vs .dylib install names.
---
 pkgs/by-name/sq/sqlcipher/package.nix | 60 +++++++++++++++++++++------
 1 file changed, 47 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
index 4040b93152b9..6ead4548ab85 100644
--- a/pkgs/by-name/sq/sqlcipher/package.nix
+++ b/pkgs/by-name/sq/sqlcipher/package.nix
@@ -29,36 +29,62 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    readline
     ncurses
     openssl
     zlib
-  ];
+  ]
+  # readline's depends on terminal APIs unavailable on iOS.
+  ++ lib.optionals (!stdenv.hostPlatform.isiOS) [ readline ];
 
   depsBuildBuild = [
     buildPackages.stdenv.cc
   ];
 
+  # autosetup/ uses an autosetup- prefix, outside the default
+  # updateAutotoolsGnuConfigScriptsHook glob. needs to be refreshed manually to include new triples.
+  postPatch = ''
+    for script in config.sub config.guess; do
+      if [ -f "autosetup/autosetup-$script" ]; then
+        cp -f "${buildPackages.gnu-config}/$script" "autosetup/autosetup-$script"
+      fi
+    done
+  '';
+
   configureFlags = [
     "--enable-threadsafe"
-    "--with-readline-inc=-I${lib.getDev readline}/include"
     "--enable-load-extension"
-  ];
+    (
+      if stdenv.hostPlatform.isiOS then
+        "--disable-readline"
+      else
+        "--with-readline-inc=-I${lib.getDev readline}/include"
+    )
+  ]
+  # The tclsqlite extension links target objects against the build
+  # platform's tclConfig.sh, which drags build libc into the target link
+  # broken for any cross build (musl, iOS). Native-only.
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ "--disable-tcl" ];
 
   env = {
-    NIX_CFLAGS_COMPILE = toString [
-      # We want feature parity with sqlite
-      sqlite.NIX_CFLAGS_COMPILE
-      "-DSQLITE_HAS_CODEC"
-      "-DSQLITE_EXTRA_INIT=sqlcipher_extra_init"
-      "-DSQLITE_EXTRA_SHUTDOWN=sqlcipher_extra_shutdown"
-      "-DSQLITE_TEMP_STORE=3"
-    ];
+    NIX_CFLAGS_COMPILE = toString (
+      [
+        # We want feature parity with sqlite
+        sqlite.NIX_CFLAGS_COMPILE
+        "-DSQLITE_HAS_CODEC"
+        "-DSQLITE_EXTRA_INIT=sqlcipher_extra_init"
+        "-DSQLITE_EXTRA_SHUTDOWN=sqlcipher_extra_shutdown"
+        "-DSQLITE_TEMP_STORE=3"
+      ]
+      # ios does not have system available
+      ++ lib.optional stdenv.hostPlatform.isiOS "-DSQLITE_NOHAVE_SYSTEM"
+    );
     LDFLAGS = toString [
       "-lssl"
       "-lcrypto"
     ];
     BUILD_CC = "$(CC_FOR_BUILD)";
+  }
+  // lib.optionalAttrs (stdenv.buildPlatform == stdenv.hostPlatform) {
     TCLLIBDIR = "${placeholder "out"}/lib/tcl${lib.versions.majorMinor tcl.version}";
   };
 
@@ -70,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/include/sqlite3ext.h $out/include/sqlcipher/sqlite3ext.h
     mv $out/lib/lib{sqlite3,sqlcipher}.a
     rm -f $out/lib/libsqlite3.0.dylib $out/lib/libsqlite3.dylib $out/lib/libsqlite3.so $out/lib/libsqlite3.so.0
+    find $out/lib -maxdepth 1 -type l -name 'libsqlite3*' -delete
     rename libsqlite3 libsqlcipher $out/lib/libsqlite3*
     mv $out/lib/pkgconfig/{sqlite3,sqlcipher}.pc
     mv $out/share/man/man1/{sqlite3,sqlcipher}.1
@@ -78,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "-lz" "-lz -lcrypto" \
       --replace-fail "includedir}" "includedir}/sqlcipher"
   ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isiOS) ''
     f=$(echo $out/lib/libsqlcipher.*.dylib)
     ln --symbolic --force "$f" $out/lib/libsqlcipher.0.dylib
     ln --symbolic --force "$f" $out/lib/libsqlcipher.dylib
@@ -88,6 +115,13 @@ stdenv.mkDerivation (finalAttrs: {
     f=$(echo $out/lib/libsqlcipher.so.*)
     ln --symbolic --force "$f" $out/lib/libsqlcipher.so.0
     ln --symbolic --force "$f" $out/lib/libsqlcipher.so
+  ''
+  + lib.optionalString stdenv.hostPlatform.isiOS ''
+    # iOS ships the versioned .so as libsqlcipher.<version>.so (no .so.<version>).
+    f=$(echo $out/lib/libsqlcipher.*.so)
+    ln -sf "$f" $out/lib/libsqlcipher.0.so
+    ln -sf "$f" $out/lib/libsqlcipher.so
+    ln -sf "$f" $out/lib/libsqlite3.so
   '';
 
   meta = {
