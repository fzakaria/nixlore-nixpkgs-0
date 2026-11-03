From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doublecmd: add aarch64-darwin build
Date: Tue, 03 Nov 2026 13:28:47 +0000
Message-ID: <582683.patch.72379b53fab0@nixpkgs.nixlore.dev>
In-Reply-To: <582683@nixpkgs.nixlore.dev>
References: <582683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582683/commits/72379b53fab01ca850f8179c4ff72e4df533c06c
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Copilot SDK in VS Code (GPT-6 Luna)
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/do/doublecmd/package.nix | 49 +++++++++++++++++++--------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
index 24e91adb3667..ce8398cfac85 100644
--- a/pkgs/by-name/do/doublecmd/package.nix
+++ b/pkgs/by-name/do/doublecmd/package.nix
@@ -15,6 +15,7 @@
 
 let
   lua = lua5_5;
+  widgetset = if stdenv.hostPlatform.isDarwin then "cocoa" else "qt5";
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,24 +33,29 @@ stdenv.mkDerivation (finalAttrs: {
     fpc
     getopt
     lazarus
-    libsForQt5.wrapQtAppsHook
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) libsForQt5.wrapQtAppsHook;
 
   buildInputs = [
     dbus
     glib
     libx11
-    libsForQt5.libqtpas
-  ];
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) libsForQt5.libqtpas;
 
-  env.NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath finalAttrs.buildInputs}";
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "--as-needed -rpath ${lib.makeLibraryPath finalAttrs.buildInputs}";
 
   postPatch = ''
     # Double Commander saves this default into the user's configuration, so use
     # the symlink installed next to the executable instead of a store path.
     substituteInPlace src/platform/lua.pas \
       --replace-fail "LuaDLL = 'liblua5.1.so.0';" "LuaDLL = '%COMMANDER_PATH%/liblua.so';"
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace src/platform/lua.pas \
+        --replace-fail "LuaDLL = 'liblua5.1.dylib';" "LuaDLL = '%COMMANDER_PATH%/liblua.dylib';"
+      patchShebangs install/darwin/install.sh
+    ''}
     patchShebangs build.sh install/linux/install.sh
     substituteInPlace build.sh \
       --replace-warn '$(which lazbuild)' '"${lazarus}/bin/lazbuild --lazarusdir=${lazarus}/share/lazarus"'
@@ -60,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    ./build.sh release qt5
+    ./build.sh release ${widgetset}
 
     runHook postBuild
   '';
@@ -68,14 +74,27 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install/linux/install.sh -I $out
-
-    cd $out/lib64/doublecmd
-
-    ln -vs ${lib.getLib lua}/lib/liblua.so.${lua.version}
-
-    ln -vs ./liblua.so.${lua.version} ./liblua.so
-    ln -vs ./liblua.so.${lua.version} ./liblua.so.${lib.versions.majorMinor lua.version}
+    ${
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          rm -f doublecmd.app/Contents/MacOS/doublecmd
+          install/darwin/install.sh "$TMPDIR"
+          mkdir -p $out/Applications
+          mv "$TMPDIR/doublecmd.app" $out/Applications/
+          cd $out/Applications/doublecmd.app/Contents/MacOS
+          ln -vs ${lib.getLib lua}/lib/liblua.${lua.version}.dylib ./liblua.dylib
+          mkdir -p $out/bin
+          ln -s $out/Applications/doublecmd.app/Contents/MacOS/doublecmd $out/bin/doublecmd
+        ''
+      else
+        ''
+          install/linux/install.sh -I $out
+          cd $out/lib64/doublecmd
+          ln -vs ${lib.getLib lua}/lib/liblua.so.${lua.version}
+          ln -vs ./liblua.so.${lua.version} ./liblua.so
+          ln -vs ./liblua.so.${lua.version} ./liblua.so.${lib.versions.majorMinor lua.version}
+        ''
+    }
 
     runHook postInstall
   '';
@@ -86,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "doublecmd";
     maintainers = [ ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
 # TODO: deal with other platforms too
