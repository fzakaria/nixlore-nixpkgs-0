From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doublecmd: improve macOS packaging
Date: Tue, 17 Nov 2026 15:06:25 +0000
Message-ID: <589551.patch.31cccd6a0c61@nixpkgs.nixlore.dev>
In-Reply-To: <589551@nixpkgs.nixlore.dev>
References: <589551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589551/commits/31cccd6a0c61921289dad8815259fe24c487869c
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot (GPT-6.1-Terra)
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/do/doublecmd/nix-paths.patch | 43 ++++++++++++++++++
 pkgs/by-name/do/doublecmd/package.nix     | 54 ++++++++---------------
 2 files changed, 62 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/do/doublecmd/nix-paths.patch

diff --git a/pkgs/by-name/do/doublecmd/nix-paths.patch b/pkgs/by-name/do/doublecmd/nix-paths.patch
new file mode 100644
index 000000000000..3f4efb9825b6
--- /dev/null
+++ b/pkgs/by-name/do/doublecmd/nix-paths.patch
@@ -0,0 +1,43 @@
+1. Use the packaged Lazarus and libssh2. Keep the Lua library path relative
+to the executable so user configurations do not retain Nix store paths.
+2. Skip DMG assets. We don't produce DMG so they're not needed.
+
+diff --git a/build.sh b/build.sh
+--- a/build.sh
++++ b/build.sh
+@@ -12,3 +12,3 @@
+ # path to lazbuild
+-export lazbuild=$(which lazbuild)
++export lazbuild="@lazarus@/bin/lazbuild --lazarusdir=@lazarus@/share/lazarus"
+ 
+diff --git a/src/platform/lua.pas b/src/platform/lua.pas
+--- a/src/platform/lua.pas
++++ b/src/platform/lua.pas
+@@ -29,5 +29,5 @@
+ {$ELSEIF DEFINED(DARWIN)}
+-  LuaDLL = 'liblua5.1.dylib';
++  LuaDLL = '%COMMANDER_PATH%/liblua.dylib';
+ {$ELSEIF DEFINED(UNIX)}
+-  LuaDLL = 'liblua5.1.so.0';
++  LuaDLL = '%COMMANDER_PATH%/liblua.so';
+ {$ENDIF}
+diff --git a/install/darwin/install.sh b/install/darwin/install.sh
+--- a/install/darwin/install.sh
++++ b/install/darwin/install.sh
+@@ -88,5 +88,2 @@
+ 
+-# Install instruction
+-cp -r install/darwin/dmg/. $1
+-
+ # Update icon-theme.cache time
+diff --git a/plugins/wfx/ftp/src/sftp/libssh.pas b/plugins/wfx/ftp/src/sftp/libssh.pas
+--- a/plugins/wfx/ftp/src/sftp/libssh.pas
++++ b/plugins/wfx/ftp/src/sftp/libssh.pas
+@@ -364,5 +364,5 @@
+     {$ELSEIF DEFINED(DARWIN)}
+-    'libssh2.dylib'
++    '@libssh2@/lib/libssh2.dylib'
+     {$ELSEIF DEFINED(UNIX)}
+-    'libssh2.so.1'
++    '@libssh2@/lib/libssh2.so.1'
+     {$ENDIF}
diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
index 3661fcb44f97..22b26d2d495a 100644
--- a/pkgs/by-name/do/doublecmd/package.nix
+++ b/pkgs/by-name/do/doublecmd/package.nix
@@ -11,6 +11,7 @@
   libsForQt5,
   lua5_5,
   libssh2,
+  replaceVars,
   writableTmpDirAsHomeHook,
 }:
 
@@ -30,6 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pl/0YmZxPZfb+nubzig9DmyGonvnitVPr5f4n8ll3Bs=";
   };
 
+  patches = [
+    (replaceVars ./nix-paths.patch {
+      inherit lazarus;
+      libssh2 = lib.getLib libssh2;
+    })
+  ];
+
   nativeBuildInputs = [
     fpc
     getopt
@@ -49,35 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "--as-needed -rpath ${lib.makeLibraryPath finalAttrs.buildInputs}";
 
   postPatch = ''
-    patchShebangs build.sh
-    substituteInPlace build.sh \
-      --replace-warn '$(which lazbuild)' '"${lazarus}/bin/lazbuild --lazarusdir=${lazarus}/share/lazarus"'
-
-    ${
-      if stdenv.hostPlatform.isDarwin then
-        ''
-          patchShebangs install/darwin/install.sh
-
-          # Double Commander saves this default into the user's configuration, so use
-          # the symlink installed next to the executable instead of a store path.
-          substituteInPlace src/platform/lua.pas \
-            --replace-fail "LuaDLL = 'liblua5.1.dylib';" "LuaDLL = '%COMMANDER_PATH%/liblua.dylib';"
-          substituteInPlace plugins/wfx/ftp/src/sftp/libssh.pas \
-            --replace-fail "'libssh2.dylib'" "'${lib.getLib libssh2}/lib/libssh2.dylib'"
-        ''
-      else
-        ''
-          patchShebangs install/linux/install.sh
-          substituteInPlace install/linux/install.sh \
-            --replace-warn '$DC_INSTALL_PREFIX/usr' '$DC_INSTALL_PREFIX'
-
-          # Same as on Darwin: use the symlink installed next to the executable.
-          substituteInPlace src/platform/lua.pas \
-            --replace-fail "LuaDLL = 'liblua5.1.so.0';" "LuaDLL = '%COMMANDER_PATH%/liblua.so';"
-          substituteInPlace plugins/wfx/ftp/src/sftp/libssh.pas \
-            --replace-fail "'libssh2.so.1'" "'${lib.getLib libssh2}/lib/libssh2.so.1'"
-        ''
-    }
+    substituteInPlace src/platform/udcversion.pas \
+      --replace-fail '{$I %DATE%}' "'$(date -u -d "@$SOURCE_DATE_EPOCH" +%Y/%m/%d)'"
+    substituteInPlace install/linux/install.sh \
+      --replace-fail '$DC_INSTALL_PREFIX/usr' '$DC_INSTALL_PREFIX'
+    patchShebangs build.sh install/${
+      if stdenv.hostPlatform.isDarwin then "darwin" else "linux"
+    }/install.sh
   '';
 
   buildPhase = ''
@@ -95,13 +81,12 @@ stdenv.mkDerivation (finalAttrs: {
       if stdenv.hostPlatform.isDarwin then
         ''
           rm -f doublecmd.app/Contents/MacOS/doublecmd
-          install/darwin/install.sh "$TMPDIR"
-          mkdir -p $out/Applications
-          mv "$TMPDIR/doublecmd.app" $out/Applications/
-          cd $out/Applications/doublecmd.app/Contents/MacOS
+          install/darwin/install.sh "$out/Applications"
+          mv "$out/Applications/doublecmd.app" "$out/Applications/Double Commander.app"
+          cd "$out/Applications/Double Commander.app/Contents/MacOS"
           ln -vs ${lib.getLib lua}/lib/liblua.${lua.version}.dylib ./liblua.dylib
           mkdir -p $out/bin
-          ln -s $out/Applications/doublecmd.app/Contents/MacOS/doublecmd $out/bin/doublecmd
+          ln -s "../Applications/Double Commander.app/Contents/MacOS/doublecmd" $out/bin/doublecmd
         ''
       else
         ''
@@ -125,4 +110,3 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
-# TODO: deal with other platforms too
