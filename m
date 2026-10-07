From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] vapoursynth: 73 -> 82
Date: Wed, 07 Oct 2026 07:00:54 +0000
Message-ID: <571200.patch.bc5a02b32aed@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/bc5a02b32aed85da8420a73d9ae71eeaa6a7cb68
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vapoursynth/ignore-vapoursynth-toml.patch |  89 ++++++++++++
 pkgs/by-name/va/vapoursynth/package.nix       | 128 +++++++-----------
 2 files changed, 140 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/va/vapoursynth/ignore-vapoursynth-toml.patch

diff --git a/pkgs/by-name/va/vapoursynth/ignore-vapoursynth-toml.patch b/pkgs/by-name/va/vapoursynth/ignore-vapoursynth-toml.patch
new file mode 100644
index 000000000000..349c5fd5d531
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth/ignore-vapoursynth-toml.patch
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
diff --git a/pkgs/by-name/va/vapoursynth/package.nix b/pkgs/by-name/va/vapoursynth/package.nix
index b6087c77a277..8f93499cfd18 100644
--- a/pkgs/by-name/va/vapoursynth/package.nix
+++ b/pkgs/by-name/va/vapoursynth/package.nix
@@ -1,109 +1,83 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  python3Packages,
+  fetchPypi,
   pkg-config,
-  autoreconfHook,
-  makeWrapper,
-  runCommandCC,
-  runCommand,
-  vapoursynth,
-  buildEnv,
+  ninja,
   zimg,
   libass,
+  glslang,
+  vulkan-headers,
+  vapoursynth,
   python3,
-  testers,
-  darwinMinVersionHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "vapoursynth";
-  version = "73";
+  version = "82";
+  pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "vapoursynth";
-    repo = "vapoursynth";
-    rev = "R${finalAttrs.version}";
-    hash = "sha256-cs+MEnOi1bwA52fiTIlGGzYjy5/m/FdoK55WSADR/gQ=";
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ESgxZiCJC6jltpySSmZfmAAbK6QjDa3q0PKWRG6nGEM=";
   };
 
+  build-system = [
+    python3Packages.meson-python
+  ];
+
   nativeBuildInputs = [
     pkg-config
-    autoreconfHook
-    makeWrapper
+    ninja
+    python3Packages.sphinx
+    python3Packages.cython
   ];
+
   buildInputs = [
     zimg
     libass
-    (python3.withPackages (
-      ps: with ps; [
-        sphinx
-        cython
-      ]
-    ))
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (darwinMinVersionHook "13.3")
+    vulkan-headers
+    glslang
   ];
 
-  enableParallelBuilding = true;
-  doInstallCheck = !stdenv.hostPlatform.isDarwin;
-
-  passthru = rec {
-    # If vapoursynth is added to the build inputs of mpv and then
-    # used in the wrapping of it, we want to know once inside the
-    # wrapper, what python3 version was used to build vapoursynth so
-    # the right python3.sitePackages will be used there.
-    inherit python3;
+  # Link system glslang
+  env.NIX_LDFLAGS = "-L${glslang.out}/lib -lglslang -lglslang-default-resource-limits";
 
-    withPlugins = import ./plugin-interface.nix {
-      inherit
-        lib
-        python3
-        buildEnv
-        runCommandCC
-        stdenv
-        runCommand
-        vapoursynth
-        makeWrapper
-        withPlugins
-        ;
-    };
+  mesonFlags = [
+    "-Db_lto=false" # fails with undefined symbols if on
+  ];
 
-    tests.version = testers.testVersion {
-      package = vapoursynth;
-      # Check Core version to prevent false positive with API version
-      version = "Core R${finalAttrs.version}";
-    };
-  };
+  patches = [
+    ./ignore-vapoursynth-toml.patch
+  ];
 
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    # Export weak symbol nixPluginDir to permit override of default plugin path
-    sed -E -i \
-      -e 's/(VS_PATH_PLUGINDIR)/(nixPluginDir ? nixPluginDir : \1)/g' \
-      -e '1i\extern char const __attribute__((weak)) nixPluginDir[];' \
-      src/core/vscore.cpp
-  '';
+  postPatch = ''
+    # Disable vendored glslang (it tries to download from the internet)
+    substituteInPlace meson.build --replace-fail \
+      "glslang_dep = subproject('glslang').get_variable('glslang_dep')" \
+      "glslang_dep = dependency('zimg', version: '>=1.4')"
 
-  postInstall = ''
-    wrapProgram $out/bin/vspipe \
-        --prefix PYTHONPATH : $out/${python3.sitePackages}
+    # Relax cython version check
+    substituteInPlace pyproject.toml --replace-fail 'Cython>=3.3.0' Cython
 
-    # VapourSynth does not include any plugins by default
-    # and emits a warning when the system plugin directory does not exist.
-    mkdir $out/lib/vapoursynth
+    # Set fallback python interpreter
+    export pythonExePath=${python3}
+    export pythonSymbolPath=${python3}/lib/libpython3${stdenv.hostPlatform.extensions.sharedLibrary}
+    export vapoursynthPath=$out/${python3.sitePackages}
+    substituteAllInPlace src/vsscript/vsscript.cpp
   '';
 
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    libv="$out/lib/libvapoursynth${stdenv.hostPlatform.extensions.sharedLibrary}"
-    if ! $NM -g -P "$libv" | grep -q '^nixPluginDir w'; then
-      echo "Weak symbol nixPluginDir is missing from $libv." >&2
-      exit 1
-    fi
+  postFixup = ''
+    # Use the right interpreter inside a python3.withPackages env
+    # Note: this is needed because the Nix sitecustomize.py removes the
+    # original NIX_ variables and prevents us from propagating it to vsscript.so
+    for prog in "$out"/bin/*; do
+      sed '1a export NIX_PYTHONEXECUTABLE_COPY=$NIX_PYTHONEXECUTABLE' -i "$prog"
+    done
 
-    runHook postInstallCheck
+    # Link pkgconfig to a normal location
+    ln -s "$out/${python3.sitePackages}/vapoursynth/pkgconfig" "$out/lib/"
   '';
 
   meta = {
