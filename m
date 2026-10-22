From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lazarus: fix tomboy-ng and ultrastardx builds
Date: Thu, 22 Oct 2026 08:19:56 +0000
Message-ID: <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
In-Reply-To: <577231@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231/commits/76390bb2d75d0c46f60a1850eb5885e306d629ad
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Copilot SDK in VS Code (GPT 6.1 Sol)
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/to/tomboy-ng/package.nix      | 19 ++++++++++++++++---
 pkgs/by-name/ul/ultrastardx/package.nix    |  4 ++--
 pkgs/development/compilers/fpc/default.nix | 17 ++++++++---------
 pkgs/development/compilers/fpc/lazarus.nix |  1 +
 4 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
index 443e09461e45..aa26752bf8ed 100644
--- a/pkgs/by-name/to/tomboy-ng/package.nix
+++ b/pkgs/by-name/to/tomboy-ng/package.nix
@@ -35,9 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     fpc
     lazarus-qt6
-    autoPatchelfHook
     qt6Packages.wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
 
   buildInputs = [
     cairo
@@ -50,7 +50,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./simplify-build-script.patch ];
 
-  postPatch = "ln -s ${finalAttrs.kcontrols} kcontrols";
+  postPatch = ''
+    ln -s ${finalAttrs.kcontrols} kcontrols
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace buildit.bash \
+      --replace-fail 'OS="linux"' 'OS="darwin"' \
+      --replace-fail 'FPCKOPT=" -B' 'FPCKOPT=" -dLCL -dLCL$WIDGET -B' \
+      --replace-fail '-Fi$LAZ_DIR/components/printers/unix ' \
+        '-Fi$LAZ_DIR/components/printers/unix -Fi$LAZ_DIR/components/printers/qt '
+  '';
 
   # The build script checks for magic files like `Qt5` or `Qt6`
   # in order to determine which graphical toolkit tomboy-ng will
@@ -58,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/tomboy-notes/tomboy-ng/blob/619da85e4e11a7d20cd7f050b6b9d960a0e11a38/scripts/PKGBUILD.Qt6#L74
   preBuild = ''
     touch Qt6
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Set here rather than in `env` so the shell expands `$SDKROOT`.
+    export NIX_LDFLAGS+=" -F${lib.getLib qt6Packages.libqtpas}/lib -syslibroot $SDKROOT"
   '';
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
index 18627d72622a..3cf371aeb273 100644
--- a/pkgs/by-name/ul/ultrastardx/package.nix
+++ b/pkgs/by-name/ul/ultrastardx/package.nix
@@ -85,8 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     make macos-app
     mkdir -p "$out/Applications" "$out/bin"
-    cp -R UltraStarDeluxe.app "$out/Applications/"
-    ln -s "$out/Applications/UltraStarDeluxe.app/Contents/MacOS/ultrastardx" \
+    cp -R "UltraStar Deluxe.app" "$out/Applications/"
+    ln -s "$out/Applications/UltraStar Deluxe.app/Contents/MacOS/ultrastardx" \
           "$out/bin/ultrastardx"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
index 17af57796c4a..7a502b24582e 100644
--- a/pkgs/development/compilers/fpc/default.nix
+++ b/pkgs/development/compilers/fpc/default.nix
@@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
 
   glibc = stdenv.cc.libc.out;
 
+  # fpc only uses clang to assemble and link, so every cc-wrapper flag is reported as unused
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";
+  };
+
   # Patch paths for linux systems. Other platforms will need their own patches.
   patches = [
     ./mark-paths.patch # mark paths for later substitution in postPatch
@@ -95,15 +100,9 @@ stdenv.mkDerivation rec {
     $out/lib/fpc/*/samplecfg $out/lib/fpc/${version} $out/etc
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for cfg in $out/lib/fpc/etc/fpc.cfg $out/etc/fpc.cfg; do
-      # Replace the Command Line Tools SDK path with the Nix SDK.
-      # Remove the Command Line Tools binary search path (-FD) to use PATH.
-      # Remove the Xcode binary search path (-FD) to use PATH.
-      substituteInPlace "$cfg" \
-        --replace-fail "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" "$SDKROOT" \
-        --replace-fail "-FD/Library/Developer/CommandLineTools/usr/bin" "" \
-        --replace-fail "-FD/Applications/Xcode.app/Contents/Developer/usr/bin" ""
-    done
+    # Remove the Xcode binary search path.
+    substituteInPlace "$out/etc/fpc.cfg" \
+      --replace-fail "-FD/Applications/Xcode.app/Contents/Developer/usr/bin" ""
   '';
 
   passthru = {
diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 2d5daf437d23..423a8304f0a0 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -133,6 +133,7 @@ stdenv.mkDerivation rec {
   env = { inherit LCL_PLATFORM; };
 
   preBuild = ''
+    # Set here rather than in `env` so the shell expands `$SDKROOT`.
     export NIX_LDFLAGS="${toString linkerFlags}"
     mkdir -p $out/share "$out/lazarus"
     tar xf ${fpc.src} --strip-components=1 -C $out/share -m
