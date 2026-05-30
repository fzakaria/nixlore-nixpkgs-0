From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vapoursynth-editor: migrate to pkgs/by-name
Date: Sat, 30 May 2026 15:11:28 +0000
Message-ID: <525992.patch.1ff66ad8298c@nixpkgs.nixlore.dev>
In-Reply-To: <525992@nixpkgs.nixlore.dev>
References: <525992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525992/commits/1ff66ad8298c6e9e9fee68f594c92b3c08ae2aac
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/va/vapoursynth-editor/package.nix |  98 +++++++++++++++++
 pkgs/by-name/va/vapoursynth/editor.nix        | 101 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 98 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/va/vapoursynth-editor/package.nix
 delete mode 100644 pkgs/by-name/va/vapoursynth/editor.nix

diff --git a/pkgs/by-name/va/vapoursynth-editor/package.nix b/pkgs/by-name/va/vapoursynth-editor/package.nix
new file mode 100644
index 000000000000..6447ca94970b
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-editor/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  runCommand,
+  python3,
+  vapoursynth,
+  qt5,
+}:
+
+let
+  unwrapped = stdenv.mkDerivation rec {
+    pname = "vapoursynth-editor";
+    version = "R19-mod-4";
+
+    src = fetchFromGitHub {
+      owner = "YomikoR";
+      repo = "vapoursynth-editor";
+      rev = lib.toLower version;
+      hash = "sha256-+/9j9DJDGXbuTvE8ZXIu6wjcof39SyatS36Q6y9hLPg=";
+    };
+
+    postPatch = ''
+      substituteInPlace pro/vsedit/vsedit.pro \
+        --replace-fail "TARGET = vsedit-32bit" "TARGET = vsedit"
+    '';
+
+    nativeBuildInputs = [
+      qt5.qmake
+      qt5.wrapQtAppsHook
+    ];
+
+    buildInputs = [
+      qt5.qtbase
+      vapoursynth
+      qt5.qtwebsockets
+    ];
+
+    dontWrapQtApps = true;
+
+    preConfigure = "cd pro";
+
+    preFixup = ''
+      cd ../build/release*
+      mkdir -p $out/bin
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      for bin in vsedit{,-job-server{,-watcher}}; do
+          mv $bin.app $out/Applications
+          makeQtWrapper $out/Applications/$bin.app/Contents/MacOS/$bin $out/bin/$bin
+          wrapQtApp $out/Applications/$bin.app/Contents/MacOS/$bin
+      done
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      for bin in vsedit{,-job-server{,-watcher}}; do
+          mv $bin $out/bin
+          wrapQtApp $out/bin/$bin
+      done
+    '';
+
+    passthru = {
+      inherit withPlugins;
+    };
+
+    meta = {
+      description = "Cross-platform editor for VapourSynth scripts";
+      homepage = "https://github.com/YomikoR/VapourSynth-Editor";
+      license = lib.licenses.mit;
+      maintainers = [ ];
+      platforms = lib.platforms.all;
+    };
+  };
+
+  withPlugins =
+    plugins:
+    let
+      vapoursynthWithPlugins = vapoursynth.withPlugins plugins;
+    in
+    runCommand "${unwrapped.name}-with-plugins"
+      {
+        inherit (unwrapped) pname version;
+        nativeBuildInputs = [ makeWrapper ];
+        passthru = {
+          withPlugins = plugins': withPlugins (plugins ++ plugins');
+        };
+      }
+      ''
+        mkdir -p $out/bin
+        for bin in vsedit{,-job-server{,-watcher}}; do
+            makeWrapper ${unwrapped}/bin/$bin $out/bin/$bin \
+                --prefix PYTHONPATH : ${vapoursynthWithPlugins}/${python3.sitePackages} \
+                --prefix LD_LIBRARY_PATH : ${vapoursynthWithPlugins}/lib
+        done
+      '';
+in
+withPlugins [ ]
diff --git a/pkgs/by-name/va/vapoursynth/editor.nix b/pkgs/by-name/va/vapoursynth/editor.nix
deleted file mode 100644
index 52b1a8b13154..000000000000
--- a/pkgs/by-name/va/vapoursynth/editor.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  runCommand,
-  python3,
-  vapoursynth,
-  qmake,
-  wrapQtAppsHook,
-  qtbase,
-  qtwebsockets,
-}:
-
-let
-  unwrapped = stdenv.mkDerivation rec {
-    pname = "vapoursynth-editor";
-    version = "R19-mod-4";
-
-    src = fetchFromGitHub {
-      owner = "YomikoR";
-      repo = "vapoursynth-editor";
-      rev = lib.toLower version;
-      hash = "sha256-+/9j9DJDGXbuTvE8ZXIu6wjcof39SyatS36Q6y9hLPg=";
-    };
-
-    postPatch = ''
-      substituteInPlace pro/vsedit/vsedit.pro \
-        --replace-fail "TARGET = vsedit-32bit" "TARGET = vsedit"
-    '';
-
-    nativeBuildInputs = [
-      qmake
-      wrapQtAppsHook
-    ];
-
-    buildInputs = [
-      qtbase
-      vapoursynth
-      qtwebsockets
-    ];
-
-    dontWrapQtApps = true;
-
-    preConfigure = "cd pro";
-
-    preFixup = ''
-      cd ../build/release*
-      mkdir -p $out/bin
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
-      for bin in vsedit{,-job-server{,-watcher}}; do
-          mv $bin.app $out/Applications
-          makeQtWrapper $out/Applications/$bin.app/Contents/MacOS/$bin $out/bin/$bin
-          wrapQtApp $out/Applications/$bin.app/Contents/MacOS/$bin
-      done
-    ''
-    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      for bin in vsedit{,-job-server{,-watcher}}; do
-          mv $bin $out/bin
-          wrapQtApp $out/bin/$bin
-      done
-    '';
-
-    passthru = {
-      inherit withPlugins;
-    };
-
-    meta = {
-      description = "Cross-platform editor for VapourSynth scripts";
-      homepage = "https://github.com/YomikoR/VapourSynth-Editor";
-      license = lib.licenses.mit;
-      maintainers = [ ];
-      platforms = lib.platforms.all;
-    };
-  };
-
-  withPlugins =
-    plugins:
-    let
-      vapoursynthWithPlugins = vapoursynth.withPlugins plugins;
-    in
-    runCommand "${unwrapped.name}-with-plugins"
-      {
-        inherit (unwrapped) pname version;
-        nativeBuildInputs = [ makeWrapper ];
-        passthru = {
-          withPlugins = plugins': withPlugins (plugins ++ plugins');
-        };
-      }
-      ''
-        mkdir -p $out/bin
-        for bin in vsedit{,-job-server{,-watcher}}; do
-            makeWrapper ${unwrapped}/bin/$bin $out/bin/$bin \
-                --prefix PYTHONPATH : ${vapoursynthWithPlugins}/${python3.sitePackages} \
-                --prefix LD_LIBRARY_PATH : ${vapoursynthWithPlugins}/lib
-        done
-      '';
-in
-withPlugins [ ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17754b9aa31d..2e5bffafd4bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5516,8 +5516,6 @@ with pkgs;
       ;
   };
 
-  vapoursynth-editor = libsForQt5.callPackage ../by-name/va/vapoursynth/editor.nix { };
-
   enchant = enchant_2;
 
   factorPackages-0_99 = callPackage ./factor-packages.nix {
