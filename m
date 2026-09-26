From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: 48.0.1 -> 49.0.2
Date: Sat, 26 Sep 2026 11:40:25 +0000
Message-ID: <567149.patch.39bd9d5ed677@nixpkgs.nixlore.dev>
In-Reply-To: <567149@nixpkgs.nixlore.dev>
References: <567149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567149/commits/39bd9d5ed677ebee1e6c2894283793ed89248cb8
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix          |  6 +-
 pkgs/by-name/wa/wasmtime/python.nix           | 90 +++++++++++++++++++
 .../python-modules/wasmtime/default.nix       | 90 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 94 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/wa/wasmtime/python.nix
 delete mode 100644 pkgs/development/python-modules/wasmtime/default.nix

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 1aa54f57cd7d..627851167b07 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -22,9 +22,9 @@ let
       cargoHash = "sha256-68EM8hDN5dFxcBnEkqDt0sX86BYYiUZXfRaXut4WYpI=";
     };
     main = {
-      version = "48.0.1";
-      hash = "sha256-nvDiKIyo0/BmwjPTfNGIX1kSVVJQbmjjT4qed0dr8cc=";
-      cargoHash = "sha256-NVea5PiuFTr1NrIcyEJSq0gFf2XkDZj/VKubHwO34U4=";
+      version = "49.0.2";
+      hash = "sha256-XwJOxAswT93KPPe1/Vv2DHHeNRUhfq68x2giRDQmK9o=";
+      cargoHash = "sha256-TjVJ0M5LFAsxHUFF88fHvSAzKqq7ZqPT2zOSnQ8X16o=";
     };
   };
   source = sources.${variant};
diff --git a/pkgs/by-name/wa/wasmtime/python.nix b/pkgs/by-name/wa/wasmtime/python.nix
new file mode 100644
index 000000000000..6d3e2c68b94a
--- /dev/null
+++ b/pkgs/by-name/wa/wasmtime/python.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+  pkgs,
+  pycparser,
+  pytestCheckHook,
+  setuptools-git-versioning,
+  setuptools,
+  writableTmpDirAsHomeHook,
+  stdenvNoCC,
+}:
+let
+  inherit (stdenvNoCC) targetPlatform;
+  systemDir = "${targetPlatform.parsed.kernel.name}-${targetPlatform.parsed.cpu.name}";
+  libExt = targetPlatform.extensions.sharedLibrary;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "wasmtime";
+  version = "49.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bytecodealliance";
+    repo = "wasmtime-py";
+    tag = finalAttrs.version;
+    hash = "sha256-OV5lT4k64P7ldbMH1SbfgU0ANnZDvXdw7FBe1NX5I2I=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools-git-versioning>=2.0,<3" "setuptools-git-versioning" \
+      --replace-fail 'build-backend = "backend"' 'build-backend = "setuptools.build_meta"'
+
+    # `wasmtime/_{extern,types,value}.py` erroneously report unreachable statements
+    substituteInPlace mypy.ini \
+      --replace-fail "warn_unreachable = True" "warn_unreachable = False"
+
+    # Don't run mypy via pytest-mypy (type checking breaks easily)
+    substituteInPlace pytest.ini \
+      --replace-fail 'addopts = --doctest-modules --mypy' 'addopts = --doctest-modules'
+
+    sed -i '/^backend-path = \[/,/^\]/d' pyproject.toml
+
+    # Use nixpkgs' wasmtime instead of downloading prebuilt C API artifacts.
+    mkdir -p wasmtime/${systemDir}
+    ln -s ${lib.getLib pkgs.wasmtime}/lib/libwasmtime${libExt} wasmtime/${systemDir}/_libwasmtime${libExt}
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  buildInputs = [ pkgs.wasmtime ];
+
+  postInstall = ''
+    # Ensure the installed module can find the shared library at runtime
+    mkdir -p "$out/${python.sitePackages}/wasmtime/${systemDir}"
+    ln -sf ${lib.getLib pkgs.wasmtime}/lib/libwasmtime${libExt} "$out/${python.sitePackages}/wasmtime/${systemDir}/_libwasmtime${libExt}"
+  '';
+
+  nativeCheckInputs = [
+    pycparser
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "wasmtime" ];
+
+  preCheck = ''
+    # cbindgen.py checks bindings against C headers during test collection.
+    ln -s ${lib.getDev pkgs.wasmtime}/include wasmtime/include
+
+    # hardening options interfere with pycparser's CC call
+    export NIX_HARDENING_ENABLE=""
+
+    # $out is first in path which causes "import file mismatch"
+    export PYTHONPATH="$PWD:$PYTHONPATH"
+  '';
+
+  meta = {
+    description = "Python WebAssembly runtime powered by Wasmtime";
+    homepage = "https://github.com/bytecodealliance/wasmtime-py";
+    changelog = "https://github.com/bytecodealliance/wasmtime-py/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.WITH lib.licenses.asl20 lib.licenses.llvm-exception;
+    maintainers = [ lib.maintainers.fab ] ++ pkgs.wasmtime.meta.maintainers;
+  };
+})
diff --git a/pkgs/development/python-modules/wasmtime/default.nix b/pkgs/development/python-modules/wasmtime/default.nix
deleted file mode 100644
index 5ce35598793e..000000000000
--- a/pkgs/development/python-modules/wasmtime/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  python,
-  pkgs,
-  pycparser,
-  pytestCheckHook,
-  setuptools-git-versioning,
-  setuptools,
-  writableTmpDirAsHomeHook,
-  stdenvNoCC,
-}:
-let
-  inherit (stdenvNoCC) targetPlatform;
-  systemDir = "${targetPlatform.parsed.kernel.name}-${targetPlatform.parsed.cpu.name}";
-  libExt = targetPlatform.extensions.sharedLibrary;
-in
-buildPythonPackage (finalAttrs: {
-  pname = "wasmtime";
-  version = "48.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bytecodealliance";
-    repo = "wasmtime-py";
-    tag = finalAttrs.version;
-    hash = "sha256-OpA/LCCYAYNULiIqcXY070wjO5vNQ/ek35wDwgjoKj0=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools-git-versioning>=2.0,<3" "setuptools-git-versioning" \
-      --replace-fail 'build-backend = "backend"' 'build-backend = "setuptools.build_meta"'
-
-    # `wasmtime/_{extern,types,value}.py` erroneously report unreachable statements
-    substituteInPlace mypy.ini \
-      --replace-fail "warn_unreachable = True" "warn_unreachable = False"
-
-    # Don't run mypy via pytest-mypy (type checking breaks easily)
-    substituteInPlace pytest.ini \
-      --replace-fail 'addopts = --doctest-modules --mypy' 'addopts = --doctest-modules'
-
-    sed -i '/^backend-path = \[/,/^\]/d' pyproject.toml
-
-    # Use nixpkgs' wasmtime instead of downloading prebuilt C API artifacts.
-    mkdir -p wasmtime/${systemDir}
-    ln -s ${lib.getLib pkgs.wasmtime}/lib/libwasmtime${libExt} wasmtime/${systemDir}/_libwasmtime${libExt}
-  '';
-
-  build-system = [
-    setuptools
-    setuptools-git-versioning
-  ];
-
-  buildInputs = [ pkgs.wasmtime ];
-
-  postInstall = ''
-    # Ensure the installed module can find the shared library at runtime
-    mkdir -p "$out/${python.sitePackages}/wasmtime/${systemDir}"
-    ln -sf ${lib.getLib pkgs.wasmtime}/lib/libwasmtime${libExt} "$out/${python.sitePackages}/wasmtime/${systemDir}/_libwasmtime${libExt}"
-  '';
-
-  nativeCheckInputs = [
-    pycparser
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  pythonImportsCheck = [ "wasmtime" ];
-
-  preCheck = ''
-    # cbindgen.py checks bindings against C headers during test collection.
-    ln -s ${lib.getDev pkgs.wasmtime}/include wasmtime/include
-
-    # hardening options interfere with pycparser's CC call
-    export NIX_HARDENING_ENABLE=""
-
-    # $out is first in path which causes "import file mismatch"
-    export PYTHONPATH="$PWD:$PYTHONPATH"
-  '';
-
-  meta = {
-    description = "Python WebAssembly runtime powered by Wasmtime";
-    homepage = "https://github.com/bytecodealliance/wasmtime-py";
-    changelog = "https://github.com/bytecodealliance/wasmtime-py/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.WITH lib.licenses.asl20 lib.licenses.llvm-exception;
-    maintainers = [ lib.maintainers.fab ] ++ pkgs.wasmtime.meta.maintainers;
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33447fd4ffaa..defe13e9a6af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22474,7 +22474,7 @@ self: super: with self; {
 
   wasmerPackages = lib.recurseIntoAttrs (callPackage ../development/python-modules/wasmer { });
 
-  wasmtime = callPackage ../development/python-modules/wasmtime { };
+  wasmtime = callPackage ../by-name/wa/wasmtime/python.nix { };
 
   wasserstein = callPackage ../development/python-modules/wasserstein { };
 
