From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: fix Windows build targets
Date: Mon, 10 Aug 2026 12:28:55 +0000
Message-ID: <551123.patch.baf7933feec9@nixpkgs.nixlore.dev>
In-Reply-To: <551123@nixpkgs.nixlore.dev>
References: <551123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551123/commits/baf7933feec9deb552410699fab1609f9e3cd7e4
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 37 +++++++++++++------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 13ab408ab607..35fb150284d7 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -4,6 +4,7 @@
   callPackage,
   makeSetupHook,
   runCommand,
+  tcl,
   tzdata,
   zip,
   zlib,
@@ -37,18 +38,26 @@ let
     ''
     + extraPatch;
 
-    nativeBuildInputs = lib.optionals (lib.versionAtLeast version "9.0") [
-      # Only used to detect the presence of zlib. Could be replaced with a stub.
-      zip
-    ];
+    nativeBuildInputs =
+      lib.optionals (lib.versionAtLeast version "9.0") [
+        # Only used to detect the presence of zlib. Could be replaced with a stub.
+        zip
+      ]
+      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) tcl;
 
     buildInputs = lib.optionals (lib.versionAtLeast version "9.0") [
       zlib
     ];
 
-    preConfigure = ''
-      cd unix
-    '';
+    preConfigure =
+      if stdenv.hostPlatform.isWindows then
+        ''
+          cd win
+        ''
+      else
+        ''
+          cd unix
+        '';
 
     # Note: pre-9.0 flags are temporarily interspersed to avoid a mass rebuild.
     configureFlags =
@@ -111,15 +120,19 @@ let
       let
         dllExtension = stdenv.hostPlatform.extensions.sharedLibrary;
         staticExtension = stdenv.hostPlatform.extensions.staticLibrary;
+        exeExtension = stdenv.hostPlatform.extensions.executable;
+        # Windows tags files as e.g. tclsh86.exe instead of tclsh8.6
+        binRelease =
+          if stdenv.hostPlatform.isWindows then (builtins.replaceStrings [ "." ] [ "" ] release) else release;
       in
       ''
         make install-private-headers
-        ln -s $out/bin/tclsh${release} $out/bin/tclsh
-        if [[ -e $out/lib/libtcl${release}${staticExtension} ]]; then
-          ln -s $out/lib/libtcl${release}${staticExtension} $out/lib/libtcl${staticExtension}
+        ln -s $out/bin/tclsh${binRelease}${exeExtension} $out/bin/tclsh${exeExtension}
+        if [[ -e $out/lib/libtcl${binRelease}${staticExtension} ]]; then
+          ln -s $out/lib/libtcl${binRelease}${staticExtension} $out/lib/libtcl${staticExtension}
         fi
-        ${lib.optionalString (!stdenv.hostPlatform.isStatic) ''
-          ln -s $out/lib/libtcl${release}${dllExtension} $out/lib/libtcl${dllExtension}
+        ${lib.optionalString (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isWindows) ''
+          ln -s $out/lib/libtcl${binRelease}${dllExtension} $out/lib/libtcl${dllExtension}
         ''}
       '';
 
