From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] vapoursynth: move under python3Packages
Date: Wed, 07 Oct 2026 07:00:57 +0000
Message-ID: <571200.patch.23e769af71f9@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/23e769af71f98280e9da291e68bfa2f7783781ec
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vapoursynth/ignore-vapoursynth-toml.patch |  89 ------------
 pkgs/by-name/va/vapoursynth/package.nix       |  94 ------------
 .../va/vapoursynth/plugin-interface.nix       | 135 ------------------
 .../python-modules/vapoursynth/default.nix    | 101 ++++++++++---
 .../vapoursynth/ignore-vapoursynth-toml.patch |  89 ++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 6 files changed, 173 insertions(+), 337 deletions(-)
 delete mode 100644 pkgs/by-name/va/vapoursynth/ignore-vapoursynth-toml.patch
 delete mode 100644 pkgs/by-name/va/vapoursynth/package.nix
 delete mode 100644 pkgs/by-name/va/vapoursynth/plugin-interface.nix
 create mode 100644 pkgs/development/python-modules/vapoursynth/ignore-vapoursynth-toml.patch

diff --git a/pkgs/by-name/va/vapoursynth/ignore-vapoursynth-toml.patch b/pkgs/by-name/va/vapoursynth/ignore-vapoursynth-toml.patch
deleted file mode 100644
index 349c5fd5d531..000000000000
--- a/pkgs/by-name/va/vapoursynth/ignore-vapoursynth-toml.patch
+++ /dev/null
@@ -1,89 +0,0 @@
-commit b50ab527e28e2bc53826c8d3b20c45318c183ab3
-Author: rnhmjoj <rnhmjoj@eurofusion.eu>
-Date:   Sun Nov 8 00:21:12 2026 +0100
-
-    Do not use vapoursynth.toml to discover the python interpreter
-    
-    We use either
-    
-    1. the interpreter the package was built with, hardcoded
-    
-    2. the wrapped interpreter of the current environment,
-       discovered using the NIX_PYTHONEXECUTABLE variable
-
-diff --git a/include/cython/vapoursynth_api.h b/include/cython/vapoursynth_api.h
-index 96aece3a..157a6759 100644
---- a/include/cython/vapoursynth_api.h
-+++ b/include/cython/vapoursynth_api.h
-@@ -18,7 +18,9 @@
- 
- 
- static decltype(_Py_DecRef) *p_Py_DecRef = nullptr;
-+static decltype(PyList_Append) *p_PyList_Append = nullptr;
- static decltype(PyObject_GetAttrString) *p_PyObject_GetAttrString = nullptr;
-+static decltype(PyUnicode_FromString) *p_PyUnicode_FromString = nullptr;
- static decltype(PyDict_GetItemString) *p_PyDict_GetItemString = nullptr;
- static decltype(PyCapsule_IsValid) *p_PyCapsule_IsValid = nullptr;
- static decltype(PyCapsule_GetPointer) *p_PyCapsule_GetPointer = nullptr;
-diff --git a/src/vsscript/vsscript.cpp b/src/vsscript/vsscript.cpp
-index 9977ce8d..26cf17a0 100644
---- a/src/vsscript/vsscript.cpp
-+++ b/src/vsscript/vsscript.cpp
-@@ -230,15 +230,16 @@ static void realInit() VS_NOEXCEPT {
- 
-     std::filesystem::path vsscriptPath = getLibraryPath();
- 
--    auto [pythonExePath, pythonSymbolPath] = readEnvConfig(vsscriptPath);
-+    std::filesystem::path pythonExePath = "@pythonExePath@";
-+    std::filesystem::path pythonSymbolPath = "@pythonSymbolPath@";
- 
--    if (pythonExePath.empty() || pythonSymbolPath.empty()) {
--#ifdef VS_TARGET_OS_WINDOWS
--        runConfigTool();
--#else
--        system("vapoursynth config >/dev/null 2>&1");
--#endif
--        std::tie(pythonExePath, pythonSymbolPath) = readEnvConfig(vsscriptPath);
-+    char * pythonExe = std::getenv("NIX_PYTHONEXECUTABLE");
-+    if (pythonExe && strlen(pythonExe) > 0) {
-+      pythonExePath = std::filesystem::path(pythonExe);
-+    }
-+    pythonExe = std::getenv("NIX_PYTHONEXECUTABLE_COPY");
-+    if (pythonExe && strlen(pythonExe) > 0) {
-+      pythonExePath = std::filesystem::path(pythonExe);
-     }
- 
-     if (pythonExePath.empty() || pythonSymbolPath.empty()) {
-@@ -254,6 +255,8 @@ static void realInit() VS_NOEXCEPT {
- 
-     p_Py_DecRef = reinterpret_cast<decltype(_Py_DecRef) *>(GET_FUNCTION_ADDRESS(libraryHandle, "_Py_DecRef"));
-     p_PyObject_GetAttrString = reinterpret_cast<decltype(PyObject_GetAttrString) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyObject_GetAttrString"));
-+    p_PyUnicode_FromString = reinterpret_cast<decltype(PyUnicode_FromString) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyUnicode_FromString"));
-+    p_PyList_Append = reinterpret_cast<decltype(PyList_Append) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyList_Append"));
-     p_PyDict_GetItemString = reinterpret_cast<decltype(PyDict_GetItemString) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyDict_GetItemString"));
-     p_PyCapsule_IsValid = reinterpret_cast<decltype(PyCapsule_IsValid) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyCapsule_IsValid"));
-     p_PyCapsule_GetPointer = reinterpret_cast<decltype(PyCapsule_GetPointer) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyCapsule_GetPointer"));
-@@ -279,6 +282,16 @@ static void realInit() VS_NOEXCEPT {
-         p_Py_SetProgramName(pythonExePath.wstring().c_str());
-         p_Py_InitializeEx(0);
-     }
-+
-+    // Add default search path
-+    PyObject *sys = p_PyImport_ImportModule("sys");
-+    PyObject *path = p_PyObject_GetAttrString(sys, "path");
-+    PyObject *new_dir = p_PyUnicode_FromString("@vapoursynthPath@");
-+    p_PyList_Append(path, new_dir);
-+    p_Py_DecRef(new_dir);
-+    p_Py_DecRef(path);
-+    p_Py_DecRef(sys);
-+
-     s = p_PyGILState_Ensure();
-     if (import_vapoursynth()) {
-         std::string reason = pendingPythonError();
-@@ -536,4 +549,4 @@ const char *VS_CC getVSScriptAPILastError() VS_NOEXCEPT {
-     if (!extendedErrorMessage.empty())
-         return extendedErrorMessage.c_str();
-     return versionError;
--}
-\ No newline at end of file
-+}
diff --git a/pkgs/by-name/va/vapoursynth/package.nix b/pkgs/by-name/va/vapoursynth/package.nix
deleted file mode 100644
index 8f93499cfd18..000000000000
--- a/pkgs/by-name/va/vapoursynth/package.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchPypi,
-  pkg-config,
-  ninja,
-  zimg,
-  libass,
-  glslang,
-  vulkan-headers,
-  vapoursynth,
-  python3,
-}:
-
-python3Packages.buildPythonPackage (finalAttrs: {
-  pname = "vapoursynth";
-  version = "82";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-ESgxZiCJC6jltpySSmZfmAAbK6QjDa3q0PKWRG6nGEM=";
-  };
-
-  build-system = [
-    python3Packages.meson-python
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    ninja
-    python3Packages.sphinx
-    python3Packages.cython
-  ];
-
-  buildInputs = [
-    zimg
-    libass
-    vulkan-headers
-    glslang
-  ];
-
-  # Link system glslang
-  env.NIX_LDFLAGS = "-L${glslang.out}/lib -lglslang -lglslang-default-resource-limits";
-
-  mesonFlags = [
-    "-Db_lto=false" # fails with undefined symbols if on
-  ];
-
-  patches = [
-    ./ignore-vapoursynth-toml.patch
-  ];
-
-  postPatch = ''
-    # Disable vendored glslang (it tries to download from the internet)
-    substituteInPlace meson.build --replace-fail \
-      "glslang_dep = subproject('glslang').get_variable('glslang_dep')" \
-      "glslang_dep = dependency('zimg', version: '>=1.4')"
-
-    # Relax cython version check
-    substituteInPlace pyproject.toml --replace-fail 'Cython>=3.3.0' Cython
-
-    # Set fallback python interpreter
-    export pythonExePath=${python3}
-    export pythonSymbolPath=${python3}/lib/libpython3${stdenv.hostPlatform.extensions.sharedLibrary}
-    export vapoursynthPath=$out/${python3.sitePackages}
-    substituteAllInPlace src/vsscript/vsscript.cpp
-  '';
-
-  postFixup = ''
-    # Use the right interpreter inside a python3.withPackages env
-    # Note: this is needed because the Nix sitecustomize.py removes the
-    # original NIX_ variables and prevents us from propagating it to vsscript.so
-    for prog in "$out"/bin/*; do
-      sed '1a export NIX_PYTHONEXECUTABLE_COPY=$NIX_PYTHONEXECUTABLE' -i "$prog"
-    done
-
-    # Link pkgconfig to a normal location
-    ln -s "$out/${python3.sitePackages}/vapoursynth/pkgconfig" "$out/lib/"
-  '';
-
-  meta = {
-    description = "Video processing framework with the future in mind";
-    homepage = "http://www.vapoursynth.com/";
-    license = lib.licenses.lgpl21;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      rnhmjoj
-      snaki
-    ];
-    mainProgram = "vspipe";
-  };
-})
diff --git a/pkgs/by-name/va/vapoursynth/plugin-interface.nix b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
deleted file mode 100644
index a9abdd63abef..000000000000
--- a/pkgs/by-name/va/vapoursynth/plugin-interface.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  lib,
-  python3,
-  buildEnv,
-  runCommandCC,
-  stdenv,
-  runCommand,
-  vapoursynth,
-  makeWrapper,
-  withPlugins,
-}:
-
-plugins:
-let
-  pythonEnvironment = python3.buildEnv.override { extraLibs = plugins; };
-
-  getRecursivePropagatedBuildInputs =
-    pkgs:
-    lib.flatten (
-      map (
-        pkg:
-        let
-          cleanPropagatedBuildInputs = lib.filter lib.isDerivation pkg.propagatedBuildInputs;
-        in
-        cleanPropagatedBuildInputs ++ (getRecursivePropagatedBuildInputs cleanPropagatedBuildInputs)
-      ) pkgs
-    );
-
-  deepPlugins = lib.unique (plugins ++ (getRecursivePropagatedBuildInputs plugins));
-
-  pluginsEnv = buildEnv {
-    name = "vapoursynth-plugins-env";
-    pathsToLink = [ "/lib/vapoursynth" ];
-    paths = deepPlugins;
-  };
-
-  # Override default plugin path through nixPluginDir symbol
-  nixPlugins =
-    runCommandCC "libvapoursynth-nix-plugins${ext}"
-      {
-        executable = true;
-        preferLocalBuild = true;
-        allowSubstitutes = false;
-        src = ''
-          char const nixPluginDir[] = "${pluginsEnv}/lib/vapoursynth";
-        '';
-      }
-      ''
-        $CC -x c -shared -fPIC - -o "$out" <<<"$src"
-      '';
-
-  ext = stdenv.hostPlatform.extensions.sharedLibrary;
-in
-if stdenv.hostPlatform.isDarwin then
-  vapoursynth.overrideAttrs (previousAttrs: {
-    pname = "vapoursynth-with-plugins";
-    configureFlags = (previousAttrs.configureFlags or [ ]) ++ [
-      "--with-plugindir=${pluginsEnv}/lib/vapoursynth"
-    ];
-  })
-else
-  runCommand "${vapoursynth.name}-with-plugins"
-    {
-      nativeBuildInputs = [ makeWrapper ];
-      passthru = {
-        inherit python3;
-        inherit (vapoursynth) src version;
-        withPlugins = plugins': withPlugins (plugins ++ plugins');
-      };
-    }
-    ''
-      mkdir -p \
-        $out/bin \
-        $out/lib/pkgconfig \
-        $out/lib/vapoursynth \
-        $out/${python3.sitePackages}
-
-      for textFile in \
-          lib/pkgconfig/vapoursynth{,-script}.pc \
-          lib/libvapoursynth.la \
-          lib/libvapoursynth-script.la \
-          ${python3.sitePackages}/vapoursynth.la
-      do
-          substitute ${vapoursynth}/$textFile $out/$textFile \
-              --replace "${vapoursynth}" "$out"
-      done
-
-      for binaryPlugin in ${pluginsEnv}/lib/vapoursynth/*; do
-          ln -s $binaryPlugin $out/''${binaryPlugin#"${pluginsEnv}/"}
-      done
-
-      for pythonPlugin in ${pythonEnvironment}/${python3.sitePackages}/*; do
-          ln -s $pythonPlugin $out/''${pythonPlugin#"${pythonEnvironment}/"}
-      done
-
-      for binaryFile in \
-          lib/libvapoursynth${ext} \
-          lib/libvapoursynth-script${ext}.0.0.0
-      do
-        old_rpath=$(patchelf --print-rpath ${vapoursynth}/$binaryFile)
-        new_rpath="$old_rpath:$out/lib"
-        patchelf \
-            --set-rpath "$new_rpath" \
-            --output $out/$binaryFile \
-            ${vapoursynth}/$binaryFile
-        patchelf \
-            --add-needed libvapoursynth-nix-plugins${ext} \
-            $out/$binaryFile
-      done
-
-      for binaryFile in \
-          ${python3.sitePackages}/vapoursynth${ext} \
-          bin/.vspipe-wrapped
-      do
-          old_rpath=$(patchelf --print-rpath ${vapoursynth}/$binaryFile)
-          new_rpath="''${old_rpath//"${vapoursynth}"/"$out"}"
-          patchelf \
-              --set-rpath "$new_rpath" \
-              --output $out/$binaryFile \
-              ${vapoursynth}/$binaryFile
-      done
-
-      ln -s ${nixPlugins} $out/lib/libvapoursynth-nix-plugins${ext}
-      ln -s ${vapoursynth}/include $out/include
-      ln -s ${vapoursynth}/lib/vapoursynth/* $out/lib/vapoursynth
-      ln -s \
-          libvapoursynth-script${ext}.0.0.0 \
-          $out/lib/libvapoursynth-script${ext}
-      ln -s \
-          libvapoursynth-script${ext}.0.0.0 \
-          $out/lib/libvapoursynth-script${ext}.0
-
-      makeWrapper $out/bin/.vspipe-wrapped $out/bin/vspipe \
-          --prefix PYTHONPATH : $out/${python3.sitePackages}
-    ''
diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
index a40c28319e93..dbf6ddfb2adb 100644
--- a/pkgs/development/python-modules/vapoursynth/default.nix
+++ b/pkgs/development/python-modules/vapoursynth/default.nix
@@ -1,32 +1,97 @@
 {
-  vapoursynth,
-  cython,
+  lib,
+  stdenv,
   buildPythonPackage,
-  unittestCheckHook,
+  fetchPypi,
+  pkg-config,
+  ninja,
+  zimg,
+  libass,
+  glslang,
+  vulkan-headers,
+  vapoursynth,
   python,
+  meson-python,
+  sphinx,
+  cython,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "vapoursynth";
-  format = "setuptools";
+  version = "82";
+  pyproject = true;
 
-  inherit (vapoursynth) version src;
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ESgxZiCJC6jltpySSmZfmAAbK6QjDa3q0PKWRG6nGEM=";
+  };
 
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    meson-python
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    ninja
+    sphinx
+    cython
+  ];
 
-  buildInputs = [ vapoursynth ];
+  buildInputs = [
+    zimg
+    libass
+    vulkan-headers
+    glslang
+  ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  # Link system glslang
+  env.NIX_LDFLAGS = "-L${glslang.out}/lib -lglslang -lglslang-default-resource-limits";
 
-  unittestFlags = [
-    "--start-directory=test"
-    "--pattern=*test.py"
+  mesonFlags = [
+    "-Db_lto=false" # fails with undefined symbols if on
   ];
 
-  passthru = {
-    withPlugins =
-      plugins: python.pkgs.vapoursynth.override { vapoursynth = vapoursynth.withPlugins plugins; };
-  };
+  patches = [
+    ./ignore-vapoursynth-toml.patch
+  ];
+
+  postPatch = ''
+    # Disable vendored glslang (it tries to download from the internet)
+    substituteInPlace meson.build --replace-fail \
+      "glslang_dep = subproject('glslang').get_variable('glslang_dep')" \
+      "glslang_dep = dependency('zimg', version: '>=1.4')"
+
+    # Relax cython version check
+    substituteInPlace pyproject.toml --replace-fail 'Cython>=3.3.0' Cython
 
-  inherit (vapoursynth) meta;
-}
+    # Set fallback python interpreter
+    export pythonExePath=${python}
+    export pythonSymbolPath=${python}/lib/libpython3${stdenv.hostPlatform.extensions.sharedLibrary}
+    export vapoursynthPath=$out/${python.sitePackages}
+    substituteAllInPlace src/vsscript/vsscript.cpp
+  '';
+
+  postFixup = ''
+    # Use the right interpreter inside a python3.withPackages env
+    # Note: this is needed because the Nix sitecustomize.py removes the
+    # original NIX_ variables and prevents us from propagating it to vsscript.so
+    for prog in "$out"/bin/*; do
+      sed '1a export NIX_PYTHONEXECUTABLE_COPY=$NIX_PYTHONEXECUTABLE' -i "$prog"
+    done
+
+    # Link pkgconfig to a normal location
+    ln -s "$out/${python.sitePackages}/vapoursynth/pkgconfig" "$out/lib/"
+  '';
+
+  meta = {
+    description = "Video processing framework with the future in mind";
+    homepage = "http://www.vapoursynth.com/";
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      rnhmjoj
+      snaki
+    ];
+    mainProgram = "vspipe";
+  };
+})
diff --git a/pkgs/development/python-modules/vapoursynth/ignore-vapoursynth-toml.patch b/pkgs/development/python-modules/vapoursynth/ignore-vapoursynth-toml.patch
new file mode 100644
index 000000000000..349c5fd5d531
--- /dev/null
+++ b/pkgs/development/python-modules/vapoursynth/ignore-vapoursynth-toml.patch
@@ -0,0 +1,89 @@
+commit b50ab527e28e2bc53826c8d3b20c45318c183ab3
+Author: rnhmjoj <rnhmjoj@eurofusion.eu>
+Date:   Sun Nov 8 00:21:12 2026 +0100
+
+    Do not use vapoursynth.toml to discover the python interpreter
+    
+    We use either
+    
+    1. the interpreter the package was built with, hardcoded
+    
+    2. the wrapped interpreter of the current environment,
+       discovered using the NIX_PYTHONEXECUTABLE variable
+
+diff --git a/include/cython/vapoursynth_api.h b/include/cython/vapoursynth_api.h
+index 96aece3a..157a6759 100644
+--- a/include/cython/vapoursynth_api.h
++++ b/include/cython/vapoursynth_api.h
+@@ -18,7 +18,9 @@
+ 
+ 
+ static decltype(_Py_DecRef) *p_Py_DecRef = nullptr;
++static decltype(PyList_Append) *p_PyList_Append = nullptr;
+ static decltype(PyObject_GetAttrString) *p_PyObject_GetAttrString = nullptr;
++static decltype(PyUnicode_FromString) *p_PyUnicode_FromString = nullptr;
+ static decltype(PyDict_GetItemString) *p_PyDict_GetItemString = nullptr;
+ static decltype(PyCapsule_IsValid) *p_PyCapsule_IsValid = nullptr;
+ static decltype(PyCapsule_GetPointer) *p_PyCapsule_GetPointer = nullptr;
+diff --git a/src/vsscript/vsscript.cpp b/src/vsscript/vsscript.cpp
+index 9977ce8d..26cf17a0 100644
+--- a/src/vsscript/vsscript.cpp
++++ b/src/vsscript/vsscript.cpp
+@@ -230,15 +230,16 @@ static void realInit() VS_NOEXCEPT {
+ 
+     std::filesystem::path vsscriptPath = getLibraryPath();
+ 
+-    auto [pythonExePath, pythonSymbolPath] = readEnvConfig(vsscriptPath);
++    std::filesystem::path pythonExePath = "@pythonExePath@";
++    std::filesystem::path pythonSymbolPath = "@pythonSymbolPath@";
+ 
+-    if (pythonExePath.empty() || pythonSymbolPath.empty()) {
+-#ifdef VS_TARGET_OS_WINDOWS
+-        runConfigTool();
+-#else
+-        system("vapoursynth config >/dev/null 2>&1");
+-#endif
+-        std::tie(pythonExePath, pythonSymbolPath) = readEnvConfig(vsscriptPath);
++    char * pythonExe = std::getenv("NIX_PYTHONEXECUTABLE");
++    if (pythonExe && strlen(pythonExe) > 0) {
++      pythonExePath = std::filesystem::path(pythonExe);
++    }
++    pythonExe = std::getenv("NIX_PYTHONEXECUTABLE_COPY");
++    if (pythonExe && strlen(pythonExe) > 0) {
++      pythonExePath = std::filesystem::path(pythonExe);
+     }
+ 
+     if (pythonExePath.empty() || pythonSymbolPath.empty()) {
+@@ -254,6 +255,8 @@ static void realInit() VS_NOEXCEPT {
+ 
+     p_Py_DecRef = reinterpret_cast<decltype(_Py_DecRef) *>(GET_FUNCTION_ADDRESS(libraryHandle, "_Py_DecRef"));
+     p_PyObject_GetAttrString = reinterpret_cast<decltype(PyObject_GetAttrString) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyObject_GetAttrString"));
++    p_PyUnicode_FromString = reinterpret_cast<decltype(PyUnicode_FromString) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyUnicode_FromString"));
++    p_PyList_Append = reinterpret_cast<decltype(PyList_Append) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyList_Append"));
+     p_PyDict_GetItemString = reinterpret_cast<decltype(PyDict_GetItemString) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyDict_GetItemString"));
+     p_PyCapsule_IsValid = reinterpret_cast<decltype(PyCapsule_IsValid) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyCapsule_IsValid"));
+     p_PyCapsule_GetPointer = reinterpret_cast<decltype(PyCapsule_GetPointer) *>(GET_FUNCTION_ADDRESS(libraryHandle, "PyCapsule_GetPointer"));
+@@ -279,6 +282,16 @@ static void realInit() VS_NOEXCEPT {
+         p_Py_SetProgramName(pythonExePath.wstring().c_str());
+         p_Py_InitializeEx(0);
+     }
++
++    // Add default search path
++    PyObject *sys = p_PyImport_ImportModule("sys");
++    PyObject *path = p_PyObject_GetAttrString(sys, "path");
++    PyObject *new_dir = p_PyUnicode_FromString("@vapoursynthPath@");
++    p_PyList_Append(path, new_dir);
++    p_Py_DecRef(new_dir);
++    p_Py_DecRef(path);
++    p_Py_DecRef(sys);
++
+     s = p_PyGILState_Ensure();
+     if (import_vapoursynth()) {
+         std::string reason = pendingPythonError();
+@@ -536,4 +549,4 @@ const char *VS_CC getVSScriptAPILastError() VS_NOEXCEPT {
+     if (!extendedErrorMessage.empty())
+         return extendedErrorMessage.c_str();
+     return versionError;
+-}
+\ No newline at end of file
++}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b1c21a9dd1e..7ff612475985 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22666,7 +22666,7 @@ self: super: with self; {
 
   vallox-websocket-api = callPackage ../development/python-modules/vallox-websocket-api { };
 
-  vapoursynth = callPackage ../development/python-modules/vapoursynth { inherit (pkgs) vapoursynth; };
+  vapoursynth = callPackage ../development/python-modules/vapoursynth { };
 
   variants = callPackage ../development/python-modules/variants { };
 
