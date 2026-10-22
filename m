From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 08:19:55 +0000
Message-ID: <577231.patch.31ae80bee9df@nixpkgs.nixlore.dev>
In-Reply-To: <577231@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231/commits/31ae80bee9dfaef1f904177a9cefc54c7202be4e
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Copilot SDK in VS Code (GPT 6.1 Sol)
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/development/compilers/fpc/default.nix  |  11 +++
 pkgs/development/compilers/fpc/lazarus.nix  | 103 +++++++++++---------
 pkgs/development/compilers/fpc/libqtpas.nix |   3 +
 3 files changed, 72 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
index 4d7b8870b576..17af57796c4a 100644
--- a/pkgs/development/compilers/fpc/default.nix
+++ b/pkgs/development/compilers/fpc/default.nix
@@ -93,6 +93,17 @@ stdenv.mkDerivation rec {
     # to resolve the location of /etc
     mkdir -p $out/etc
     $out/lib/fpc/*/samplecfg $out/lib/fpc/${version} $out/etc
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for cfg in $out/lib/fpc/etc/fpc.cfg $out/etc/fpc.cfg; do
+      # Replace the Command Line Tools SDK path with the Nix SDK.
+      # Remove the Command Line Tools binary search path (-FD) to use PATH.
+      # Remove the Xcode binary search path (-FD) to use PATH.
+      substituteInPlace "$cfg" \
+        --replace-fail "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" "$SDKROOT" \
+        --replace-fail "-FD/Library/Developer/CommandLineTools/usr/bin" "" \
+        --replace-fail "-FD/Applications/Xcode.app/Contents/Developer/usr/bin" ""
+    done
   '';
 
   passthru = {
diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 6b13bd280e21..2d5daf437d23 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -40,9 +40,54 @@ let
     )
   );
 
-  LCL_PLATFORM = if withQt then "qt${qtVersion}" else "gtk3";
+  LCL_PLATFORM =
+    if withQt then
+      "qt${qtVersion}"
+    else if stdenv.hostPlatform.isDarwin then
+      "cocoa"
+    else
+      "gtk3";
 
   qtVersion = lib.versions.major qtbase.version;
+  linuxBuildInputs = [
+    # GTK is required on Linux even when building the Qt variant.
+    gtk3
+    glib
+    libxi
+    xorgproto
+    libx11
+    libxext
+    pango
+    atk
+    gdk-pixbuf
+    harfbuzz
+  ];
+
+  linkerFlags =
+    if stdenv.hostPlatform.isDarwin then
+      [ "-syslibroot $SDKROOT" ] ++ lib.optional withQt "-F${lib.getLib libqtpas}/lib"
+    else
+      [
+        "-L${lib.getLib stdenv.cc.cc}/lib"
+        "-lX11"
+        "-lXext"
+        "-lXi"
+        "-latk-1.0"
+        "-lc"
+        "-lcairo"
+        "-lgcc_s"
+        "-lgdk-3"
+        "-lgdk_pixbuf-2.0"
+        "-lglib-2.0"
+        "-lgtk-3"
+        "-lpango-1.0"
+        "-lharfbuzz"
+        "-lharfbuzz-gobject"
+      ]
+      ++ lib.optionals withQt [
+        "-L${lib.getLib libqtpas}/lib"
+        "-lQt${qtVersion}Pas"
+      ];
 in
 stdenv.mkDerivation rec {
   pname = "lazarus-${LCL_PLATFORM}";
@@ -58,20 +103,10 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    # we need gtk unconditionally as that is the default target when building applications with lazarus
     fpc
-    gtk3
-    glib
-    libxi
-    xorgproto
-    libx11
-    libxext
-    pango
-    atk
     stdenv.cc
-    gdk-pixbuf
-    harfbuzz
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux linuxBuildInputs
   ++ lib.optionals withQt [
     libqtpas
     qtbase
@@ -95,34 +130,10 @@ stdenv.mkDerivation rec {
     "bigide"
   ];
 
-  env = {
-    inherit LCL_PLATFORM;
-    NIX_LDFLAGS = toString (
-      [
-        "-L${lib.getLib stdenv.cc.cc}/lib"
-        "-lX11"
-        "-lXext"
-        "-lXi"
-        "-latk-1.0"
-        "-lc"
-        "-lcairo"
-        "-lgcc_s"
-        "-lgdk-3"
-        "-lgdk_pixbuf-2.0"
-        "-lglib-2.0"
-        "-lgtk-3"
-        "-lpango-1.0"
-        "-lharfbuzz"
-        "-lharfbuzz-gobject"
-      ]
-      ++ lib.optionals withQt [
-        "-L${lib.getLib libqtpas}/lib"
-        "-lQt${qtVersion}Pas"
-      ]
-    );
-  };
+  env = { inherit LCL_PLATFORM; };
 
   preBuild = ''
+    export NIX_LDFLAGS="${toString linkerFlags}"
     mkdir -p $out/share "$out/lazarus"
     tar xf ${fpc.src} --strip-components=1 -C $out/share -m
     substituteInPlace ide/packages/ideconfig/include/unix/lazbaseconf.inc \
@@ -139,12 +150,14 @@ stdenv.mkDerivation rec {
         --prefix NIX_LDFLAGS_${binutils.suffixSalt} ' ' "${ldFlags}" \
         --prefix LCL_PLATFORM ' ' "$LCL_PLATFORM" \
         --prefix PATH ':' "${
-          lib.makeBinPath [
-            fpc
-            gdb
-            gnumake
-            binutils
-          ]
+          lib.makeBinPath (
+            [
+              fpc
+              gnumake
+              binutils
+            ]
+            ++ lib.optional stdenv.hostPlatform.isLinux gdb
+          )
         }"
     '';
 
@@ -153,6 +166,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.lazarus.freepascal.org";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
   };
 }
diff --git a/pkgs/development/compilers/fpc/libqtpas.nix b/pkgs/development/compilers/fpc/libqtpas.nix
index 19b561de532c..32307b1cf1d9 100644
--- a/pkgs/development/compilers/fpc/libqtpas.nix
+++ b/pkgs/development/compilers/fpc/libqtpas.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ qmake ];
 
+  # Tell qmake to embed an absolute library path on macOS.
+  qmakeFlags = lib.optional stdenv.hostPlatform.isDarwin "QMAKE_SONAME_PREFIX=${placeholder "out"}/lib";
+
   buildInputs = [
     qtbase
   ]
