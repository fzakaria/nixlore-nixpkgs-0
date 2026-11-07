From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpc: save $SDKROOT in config
Date: Sat, 07 Nov 2026 09:25:09 +0000
Message-ID: <584348.patch.58d5c5faf7f7@nixpkgs.nixlore.dev>
In-Reply-To: <584348@nixpkgs.nixlore.dev>
References: <584348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584348/commits/58d5c5faf7f74a52126445106eaf83b0679d7dbc
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Copilot SDK in VS Code (GPT 6 Astra)
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 doc/stdenv/platform-notes.chapter.md       |  4 ++
 pkgs/by-name/to/tomboy-ng/package.nix      |  7 ++-
 pkgs/development/compilers/fpc/default.nix | 25 +++++++----
 pkgs/development/compilers/fpc/lazarus.nix | 52 +++++++++++-----------
 4 files changed, 48 insertions(+), 40 deletions(-)

diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index 7b18ef044745..340f47ce1531 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -87,6 +87,10 @@ stdenv.mkDerivation {
 }
 ```
 
+Free Pascal's macOS configuration fixes `-XR` to its `apple-sdk` input; environment variables and downstream SDK inputs do not change it.
+Select another SDK with `-XR` or `fpc.override { apple-sdk = pkgs.apple-sdk_27; }`.
+When bypassing the packaged configuration (e.g., with `-n`), supply `-XR` explicitly.
+
 #### What is a “deployment target” (or minimum version)? {#sec-darwin-troubleshooting-using-deployment-targets}
 
 The “deployment target” refers to the minimum version of macOS that is expected to run an application.
diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
index aa26752bf8ed..fd6acef4731e 100644
--- a/pkgs/by-name/to/tomboy-ng/package.nix
+++ b/pkgs/by-name/to/tomboy-ng/package.nix
@@ -67,10 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/tomboy-notes/tomboy-ng/blob/619da85e4e11a7d20cd7f050b6b9d960a0e11a38/scripts/PKGBUILD.Qt6#L74
   preBuild = ''
     touch Qt6
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Set here rather than in `env` so the shell expands `$SDKROOT`.
-    export NIX_LDFLAGS+=" -F${lib.getLib qt6Packages.libqtpas}/lib -syslibroot $SDKROOT"
   '';
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
@@ -86,6 +82,9 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     COMPILER = lib.getExe' fpc "fpc";
     LAZ_DIR = "${lazarus-qt6}/share/lazarus";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-F${lib.getLib qt6Packages.libqtpas}/lib";
   };
 
   meta = {
diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
index 7a502b24582e..47f5ea8ba053 100644
--- a/pkgs/development/compilers/fpc/default.nix
+++ b/pkgs/development/compilers/fpc/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  apple-sdk,
   fetchurl,
   gawk,
   fetchpatch,
@@ -35,13 +36,15 @@ stdenv.mkDerivation rec {
   buildInputs = [
     startFPC
     gawk
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk;
 
   glibc = stdenv.cc.libc.out;
 
   # fpc only uses clang to assemble and link, so every cc-wrapper flag is reported as unused
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";
+    NIX_LDFLAGS = "-L${lib.getLib libiconv}/lib";
   };
 
   # Patch paths for linux systems. Other platforms will need their own patches.
@@ -61,9 +64,13 @@ stdenv.mkDerivation rec {
     substituteInPlace fpcsrc/compiler/systems/t_linux.pas --subst-var-by dynlinker-prefix "${glibc}"
     substituteInPlace fpcsrc/compiler/systems/t_linux.pas --subst-var-by syslibpath "${glibc}/lib"
 
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     substituteInPlace fpcsrc/compiler/systems/t_darwin.pas \
       --replace-fail "LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib',true)" "LibrarySearchPath.AddLibraryPath(sysrootpath,'$SDKROOT/usr/lib',true)"
 
+  ''
+  + ''
     # Replace the `codesign --remove-signature` command with a custom script, since `codesign` is not available
     # in nixpkgs
     # Remove the -no_uuid strip flag which does not work on llvm-strip, only
@@ -76,14 +83,11 @@ stdenv.mkDerivation rec {
       --replace "-no_uuid" ""
   '';
 
-  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    NIX_LDFLAGS="-syslibroot $SDKROOT -L${lib.getLib libiconv}/lib"
-  '';
-
   makeFlags = [
     "NOGDB=1"
     "FPC=${startFPC}/bin/fpc"
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "OPT=-XR${apple-sdk.sdkroot}";
 
   installFlags = [ "INSTALL_PREFIX=\${out}" ];
 
@@ -100,9 +104,12 @@ stdenv.mkDerivation rec {
     $out/lib/fpc/*/samplecfg $out/lib/fpc/${version} $out/etc
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Remove the Xcode binary search path.
-    substituteInPlace "$out/etc/fpc.cfg" \
-      --replace-fail "-FD/Applications/Xcode.app/Contents/Developer/usr/bin" ""
+    for config in "$out/etc/fpc.cfg" "$out/lib/fpc/etc/fpc.cfg"; do
+      printf '%s\n' "-XR${apple-sdk.sdkroot}" >> "$config"
+      # Remove the Xcode binary search path.
+      substituteInPlace "$config" \
+        --replace-fail "-FD/Applications/Xcode.app/Contents/Developer/usr/bin" ""
+    done
   '';
 
   passthru = {
diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 423a8304f0a0..8a1aa14c48d9 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -63,9 +63,9 @@ let
     harfbuzz
   ];
 
-  linkerFlags =
+  linkerFlags = toString (
     if stdenv.hostPlatform.isDarwin then
-      [ "-syslibroot $SDKROOT" ] ++ lib.optional withQt "-F${lib.getLib libqtpas}/lib"
+      lib.optional withQt "-F${lib.getLib libqtpas}/lib"
     else
       [
         "-L${lib.getLib stdenv.cc.cc}/lib"
@@ -87,9 +87,10 @@ let
       ++ lib.optionals withQt [
         "-L${lib.getLib libqtpas}/lib"
         "-lQt${qtVersion}Pas"
-      ];
+      ]
+  );
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lazarus-${LCL_PLATFORM}";
   inherit version;
 
@@ -130,37 +131,34 @@ stdenv.mkDerivation rec {
     "bigide"
   ];
 
-  env = { inherit LCL_PLATFORM; };
+  env = {
+    inherit LCL_PLATFORM;
+    NIX_LDFLAGS = linkerFlags;
+  };
 
   preBuild = ''
-    # Set here rather than in `env` so the shell expands `$SDKROOT`.
-    export NIX_LDFLAGS="${toString linkerFlags}"
     mkdir -p $out/share "$out/lazarus"
     tar xf ${fpc.src} --strip-components=1 -C $out/share -m
     substituteInPlace ide/packages/ideconfig/include/unix/lazbaseconf.inc \
       --replace '/usr/fpcsrc' "$out/share/fpcsrc"
   '';
 
-  postInstall =
-    let
-      ldFlags = ''$(echo "$NIX_LDFLAGS" | sed -re 's/-rpath [^ ]+//g' | sed -re 's/(^ *| *$)//g;')'';
-    in
-    ''
-      wrapProgram $out/bin/startlazarus \
-        --prefix NIX_LDFLAGS ' ' "${ldFlags}" \
-        --prefix NIX_LDFLAGS_${binutils.suffixSalt} ' ' "${ldFlags}" \
-        --prefix LCL_PLATFORM ' ' "$LCL_PLATFORM" \
-        --prefix PATH ':' "${
-          lib.makeBinPath (
-            [
-              fpc
-              gnumake
-              binutils
-            ]
-            ++ lib.optional stdenv.hostPlatform.isLinux gdb
-          )
-        }"
-    '';
+  postInstall = ''
+    wrapProgram $out/bin/startlazarus \
+      --prefix NIX_LDFLAGS ' ' "${linkerFlags}" \
+      --prefix NIX_LDFLAGS_${binutils.suffixSalt} ' ' "${linkerFlags}" \
+      --prefix LCL_PLATFORM ' ' "$LCL_PLATFORM" \
+      --prefix PATH ':' "${
+        lib.makeBinPath (
+          [
+            fpc
+            gnumake
+            binutils
+          ]
+          ++ lib.optional stdenv.hostPlatform.isLinux gdb
+        )
+      }"
+  '';
 
   meta = {
     description = "Graphical IDE for the FreePascal language";
