From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] vapoursynth-editor: R19-mod-6.8 -> R19-mod-6.10
Date: Wed, 07 Oct 2026 07:01:01 +0000
Message-ID: <571200.patch.fcb228432624@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/fcb22843262430a6c34dd8f74f4b0f71d7bdf8ec
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hardcode-libvsscript.patch                |  33 ++++
 .../by-name/va/vapoursynth-editor/package.nix | 145 ++++++++----------
 2 files changed, 96 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/va/vapoursynth-editor/hardcode-libvsscript.patch

diff --git a/pkgs/by-name/va/vapoursynth-editor/hardcode-libvsscript.patch b/pkgs/by-name/va/vapoursynth-editor/hardcode-libvsscript.patch
new file mode 100644
index 000000000000..5bd62f918c94
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-editor/hardcode-libvsscript.patch
@@ -0,0 +1,33 @@
+commit 8a37b87d26c1421db9aec8d43899f8aa03c565d4
+Author: rnhmjoj <rnhmjoj@eurofusion.eu>
+Date:   Mon Nov 9 02:58:49 2026 +0100
+
+    hardcode libvsscript.so path
+
+diff --git a/common-src/vapoursynth/vs_script_library.cpp b/common-src/vapoursynth/vs_script_library.cpp
+index c579abf..a09a5ad 100644
+--- a/common-src/vapoursynth/vs_script_library.cpp
++++ b/common-src/vapoursynth/vs_script_library.cpp
+@@ -489,7 +489,7 @@ bool VSScriptLibrary::initLibrary2()
+ 	auto load_from_path = [&]()
+ 	{
+ 		m_vsScriptLibrary.unload();
+-		m_vsScriptLibrary.setFileName(libraryNameOld);
++		m_vsScriptLibrary.setFileName("@vsscriptPath@");
+ 		loaded = m_vsScriptLibrary.load();
+ 		if(loaded)
+ 		{
+@@ -509,12 +509,12 @@ bool VSScriptLibrary::initLibrary2()
+ 	}
+ 	else
+ 	{
++		if(!loaded) load_from_path();
+ 		if(!loaded) load_from_python();
+ 		if(!loaded) load_from_env();
+ 		if(!loaded) load_from_list2();
+ 		if(!loaded) load_from_list();
+ 		if(!loaded) load_from_registry();
+-		if(!loaded) load_from_path();
+ 	}
+ 
+ 	if(!m_cpVSSAPI)
diff --git a/pkgs/by-name/va/vapoursynth-editor/package.nix b/pkgs/by-name/va/vapoursynth-editor/package.nix
index 48763eb91bde..793bb7395e4f 100644
--- a/pkgs/by-name/va/vapoursynth-editor/package.nix
+++ b/pkgs/by-name/va/vapoursynth-editor/package.nix
@@ -4,100 +4,81 @@
   fetchFromGitHub,
   makeWrapper,
   runCommand,
-  python3,
-  vapoursynth,
+  python3Packages,
   qt6,
 }:
 
 let
-  unwrapped = stdenv.mkDerivation rec {
-    pname = "vapoursynth-editor";
-    version = "R19-mod-6.8";
+  inherit (python3Packages) vapoursynth;
+  vsPath = "${vapoursynth}/${vapoursynth.pythonModule.sitePackages}/vapoursynth";
+in
 
-    src = fetchFromGitHub {
-      owner = "YomikoR";
-      repo = "vapoursynth-editor";
-      tag = version;
-      hash = "sha256-eSdyhKRNsZeSRqkn5SzbB5YRuKehgCJD03PYiD5zQ/Y=";
-    };
+stdenv.mkDerivation rec {
+  pname = "vapoursynth-editor";
+  version = "R19-mod-6.10";
 
-    postPatch = ''
-      substituteInPlace pro/vsedit/vsedit.pro \
-        --replace-fail "TARGET = vsedit-32bit" "TARGET = vsedit"
-    '';
+  src = fetchFromGitHub {
+    owner = "YomikoR";
+    repo = "vapoursynth-editor";
+    tag = version;
+    hash = "sha256-T2pp1kXXc4mvTSKnjRp55xSkJs2jl70JqzshPvyrUIk=";
+  };
 
-    nativeBuildInputs = [
-      qt6.qmake
-      qt6.wrapQtAppsHook
-    ];
+  patches = [
+    ./hardcode-libvsscript.patch
+  ];
 
-    buildInputs = [
-      qt6.qtbase
-      vapoursynth
-      qt6.qtwebsockets
-      qt6.qt5compat
-    ];
+  postPatch = ''
+    export vsscriptPath='${vsPath}/libvsscript.so'
+    substituteInPlace pro/vsedit/vsedit.pro \
+      --replace-fail "TARGET = vsedit-32bit" "TARGET = vsedit"
+    substituteAllInPlace common-src/vapoursynth/vs_script_library.cpp
+  '';
 
-    # ../../common-src/helpers.h:4:10: fatal error: VapourSynth4.h: No such file or directory
-    env.NIX_CFLAGS_COMPILE = "-I${lib.getInclude vapoursynth}/include/vapoursynth";
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
 
-    dontWrapQtApps = true;
+  buildInputs = [
+    qt6.qtbase
+    vapoursynth
+    qt6.qtwebsockets
+    qt6.qt5compat
+  ];
 
-    preConfigure = "cd pro";
+  env.VS_INCLUDE_PATH = "${vsPath}/include";
+  preConfigure = "cd pro";
 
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
+  dontWrapQtApps = true;
+  preFixup = ''
+    cd ../build/release*
+    mkdir -p $out/bin
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    for bin in vsedit{,-job-server{,-watcher}}; do
+        mv $bin.app $out/Applications
+        makeQtWrapper $out/Applications/$bin.app/Contents/MacOS/$bin $out/bin/$bin
+        wrapQtApp $out/Applications/$bin.app/Contents/MacOS/$bin
+    done
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    for bin in vsedit{,-job-server{,-watcher}}; do
+        mv $bin $out/bin
+        wrapQtApp $out/bin/$bin
+    done
+  '';
 
-    passthru = {
-      inherit withPlugins;
-    };
+  # Make it a python package, so it can be added to python3.withPackages
+  passthru.pythonModule = vapoursynth.pythonModule;
+  passthru.requiredPythonModules = [ vapoursynth ];
 
-    meta = {
-      description = "Cross-platform editor for VapourSynth scripts";
-      homepage = "https://github.com/YomikoR/VapourSynth-Editor";
-      license = lib.licenses.mit;
-      maintainers = [ ];
-      platforms = lib.platforms.all;
-    };
+  meta = {
+    description = "Cross-platform editor for VapourSynth scripts";
+    homepage = "https://github.com/YomikoR/VapourSynth-Editor";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
   };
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
-        meta.license = lib.licenses.mit; # License of wrapper itself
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
+}
