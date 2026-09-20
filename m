From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] klipper: move to by-name
Date: Sun, 20 Sep 2026 18:10:52 +0000
Message-ID: <565300.patch.ab5dba2343a2@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/ab5dba2343a27fb6df47690aa1660d88dbbfeef5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/kl/klipper/cross-ffi.patch |  14 +++
 pkgs/by-name/kl/klipper/package.nix     | 156 ++++++++++++++++++++++++
 pkgs/servers/klipper/cross-ffi.patch    |  14 ---
 pkgs/servers/klipper/default.nix        | 156 ------------------------
 pkgs/top-level/all-packages.nix         |   2 -
 5 files changed, 170 insertions(+), 172 deletions(-)
 create mode 100644 pkgs/by-name/kl/klipper/cross-ffi.patch
 create mode 100644 pkgs/by-name/kl/klipper/package.nix
 delete mode 100644 pkgs/servers/klipper/cross-ffi.patch
 delete mode 100644 pkgs/servers/klipper/default.nix

diff --git a/pkgs/by-name/kl/klipper/cross-ffi.patch b/pkgs/by-name/kl/klipper/cross-ffi.patch
new file mode 100644
index 000000000000..9535d29c723f
--- /dev/null
+++ b/pkgs/by-name/kl/klipper/cross-ffi.patch
@@ -0,0 +1,14 @@
+diff --git a/klippy/chelper/__init__.py b/klippy/chelper/__init__.py
+index c26196e..b00bd97 100644
+--- a/chelper/__init__.py
++++ b/chelper/__init__.py
+@@ -318,11 +318,6 @@ def get_ffi():
+         FFI_main = cffi.FFI()
+         for d in defs_all:
+             FFI_main.cdef(d)
+-        FFI_lib = FFI_main.dlopen(destlib)
+-        # Setup error logging
+-        pyhelper_logging_callback = FFI_main.callback("void func(const char *)",
+-                                                      logging_callback)
+-        FFI_lib.set_python_logging_callback(pyhelper_logging_callback)
+     return FFI_main, FFI_lib
diff --git a/pkgs/by-name/kl/klipper/package.nix b/pkgs/by-name/kl/klipper/package.nix
new file mode 100644
index 000000000000..4d1d1359483b
--- /dev/null
+++ b/pkgs/by-name/kl/klipper/package.nix
@@ -0,0 +1,156 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  python3,
+  python3Packages,
+  extraPythonPackages ? ps: [ ],
+  unstableGitUpdater,
+  makeWrapper,
+  writeShellScript,
+}:
+let
+  isCross = (stdenv.hostPlatform != stdenv.buildPlatform);
+in
+stdenv.mkDerivation rec {
+  pname = "klipper";
+  version = "0.13.0-unstable-2026-09-28";
+
+  src = fetchFromGitHub {
+    owner = "Klipper3d";
+    repo = "klipper";
+    rev = "7bc4d09465d31cd30fc0822e8d0abe02cc8c547f";
+    sha256 = "sha256-DcRYuS2pxM3clbmk93GZhWAFjwoDVF7ZqNBTq2fm8x0=";
+  };
+
+  sourceRoot = "${src.name}/klippy";
+
+  # NB: This is needed for the postBuild step
+  nativeBuildInputs = [
+    python3Packages.cffi
+    makeWrapper
+  ];
+
+  buildInputs = [
+    (python3.withPackages (
+      p:
+      with p;
+      [
+        python-can
+        cffi
+        pyserial
+        greenlet
+        jinja2
+        markupsafe
+        numpy
+      ]
+      ++ extraPythonPackages p
+    ))
+  ];
+
+  # we need to run this to prebuild the chelper .so. However when cross
+  # compiling, a patch is temporarily required during the build process to
+  # prevent the build process from using dlopen() on this .so which has been
+  # built for a foreign architecture. We then place the unpatched __init__.py
+  # back, as this dlopen() call is required at runtime
+  postBuild =
+    if isCross then
+      ''
+        python ./chelper/__init__.py
+        mv ./chelper/__init__unpatched.py ./chelper/__init__.py
+      ''
+    else
+      ''
+        python ./chelper/__init__.py
+      '';
+
+  prePatch = lib.optionalString isCross ''
+    cp ./chelper/__init__.py ./chelper/__init__unpatched.py
+  '';
+
+  patches = lib.optionals isCross [
+    # https://github.com/Klipper3d/klipper/pull/7254
+    ./cross-ffi.patch
+  ];
+
+  # Python 3 is already supported but shebangs aren't updated yet
+  postPatch = ''
+    for file in klippy.py console.py parsedump.py; do
+      substituteInPlace $file \
+        --replace-warn '/usr/bin/env python2' '/usr/bin/env python'
+    done
+
+    # needed for cross compilation
+    substituteInPlace ./chelper/__init__*.py \
+      --replace-warn 'GCC_CMD = "gcc"' 'GCC_CMD = "${stdenv.cc.targetPrefix}cc"'
+  '';
+
+  pythonInterpreter =
+    (python3.withPackages (
+      p: with p; [
+        numpy
+        matplotlib
+        python-can
+      ]
+    )).interpreter;
+
+  pythonScriptWrapper = writeShellScript pname ''
+    ${pythonInterpreter} "@out@/lib/scripts/@script@" "$@"
+  '';
+
+  # NB: We don't move the main entry point into `/bin`, or even symlink it,
+  # because it uses relative paths to find necessary modules. We could wrap but
+  # this is used 99% of the time as a service, so it's not worth the effort.
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/klipper
+    cp -r ./* $out/lib/klipper
+
+    # Moonraker expects `config_examples` and `docs` to be available
+    # under `klipper_path`
+    cp -r $src/docs $out/lib/docs
+    cp -r $src/config $out/lib/config
+    cp -r $src/klippy $out/lib/klippy
+    mkdir -p $out/lib/scripts
+    cp -r $src/scripts/* $out/lib/scripts
+    cp $src/lib/katapult/flashtool.py $out/lib/scripts/flash_can.py
+
+    # Add version information. For the normal procedure see https://www.klipper3d.org/Packaging.html#versioning
+    # This is done like this because scripts/make_version.py is not available when sourceRoot is set to "${src.name}/klippy"
+    echo "${version}-NixOS" > $out/lib/klipper/.version
+
+    mkdir -p $out/bin
+    chmod 755 $out/lib/klipper/klippy.py
+    makeWrapper $out/lib/klipper/klippy.py $out/bin/klippy --chdir $out/lib/klipper
+
+    substitute "$pythonScriptWrapper" "$out/bin/klipper-calibrate-shaper" \
+      --subst-var "out" \
+      --subst-var-by "script" "calibrate_shaper.py"
+    chmod 755 "$out/bin/klipper-calibrate-shaper"
+
+    substitute "$pythonScriptWrapper" "$out/bin/klipper-canbus-query" \
+      --subst-var "out" \
+      --subst-var-by "script" "canbus_query.py"
+    chmod 755 "$out/bin/klipper-canbus-query"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = meta.homepage;
+    tagPrefix = "v";
+  };
+
+  meta = {
+    description = "Klipper 3D printer firmware";
+    mainProgram = "klippy";
+    homepage = "https://github.com/Klipper3d/klipper";
+    maintainers = with lib.maintainers; [
+      lovesegfault
+      zhaofengli
+      cab404
+    ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/servers/klipper/cross-ffi.patch b/pkgs/servers/klipper/cross-ffi.patch
deleted file mode 100644
index 9535d29c723f..000000000000
--- a/pkgs/servers/klipper/cross-ffi.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/klippy/chelper/__init__.py b/klippy/chelper/__init__.py
-index c26196e..b00bd97 100644
---- a/chelper/__init__.py
-+++ b/chelper/__init__.py
-@@ -318,11 +318,6 @@ def get_ffi():
-         FFI_main = cffi.FFI()
-         for d in defs_all:
-             FFI_main.cdef(d)
--        FFI_lib = FFI_main.dlopen(destlib)
--        # Setup error logging
--        pyhelper_logging_callback = FFI_main.callback("void func(const char *)",
--                                                      logging_callback)
--        FFI_lib.set_python_logging_callback(pyhelper_logging_callback)
-     return FFI_main, FFI_lib
diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
deleted file mode 100644
index 4d1d1359483b..000000000000
--- a/pkgs/servers/klipper/default.nix
+++ /dev/null
@@ -1,156 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  python3,
-  python3Packages,
-  extraPythonPackages ? ps: [ ],
-  unstableGitUpdater,
-  makeWrapper,
-  writeShellScript,
-}:
-let
-  isCross = (stdenv.hostPlatform != stdenv.buildPlatform);
-in
-stdenv.mkDerivation rec {
-  pname = "klipper";
-  version = "0.13.0-unstable-2026-09-28";
-
-  src = fetchFromGitHub {
-    owner = "Klipper3d";
-    repo = "klipper";
-    rev = "7bc4d09465d31cd30fc0822e8d0abe02cc8c547f";
-    sha256 = "sha256-DcRYuS2pxM3clbmk93GZhWAFjwoDVF7ZqNBTq2fm8x0=";
-  };
-
-  sourceRoot = "${src.name}/klippy";
-
-  # NB: This is needed for the postBuild step
-  nativeBuildInputs = [
-    python3Packages.cffi
-    makeWrapper
-  ];
-
-  buildInputs = [
-    (python3.withPackages (
-      p:
-      with p;
-      [
-        python-can
-        cffi
-        pyserial
-        greenlet
-        jinja2
-        markupsafe
-        numpy
-      ]
-      ++ extraPythonPackages p
-    ))
-  ];
-
-  # we need to run this to prebuild the chelper .so. However when cross
-  # compiling, a patch is temporarily required during the build process to
-  # prevent the build process from using dlopen() on this .so which has been
-  # built for a foreign architecture. We then place the unpatched __init__.py
-  # back, as this dlopen() call is required at runtime
-  postBuild =
-    if isCross then
-      ''
-        python ./chelper/__init__.py
-        mv ./chelper/__init__unpatched.py ./chelper/__init__.py
-      ''
-    else
-      ''
-        python ./chelper/__init__.py
-      '';
-
-  prePatch = lib.optionalString isCross ''
-    cp ./chelper/__init__.py ./chelper/__init__unpatched.py
-  '';
-
-  patches = lib.optionals isCross [
-    # https://github.com/Klipper3d/klipper/pull/7254
-    ./cross-ffi.patch
-  ];
-
-  # Python 3 is already supported but shebangs aren't updated yet
-  postPatch = ''
-    for file in klippy.py console.py parsedump.py; do
-      substituteInPlace $file \
-        --replace-warn '/usr/bin/env python2' '/usr/bin/env python'
-    done
-
-    # needed for cross compilation
-    substituteInPlace ./chelper/__init__*.py \
-      --replace-warn 'GCC_CMD = "gcc"' 'GCC_CMD = "${stdenv.cc.targetPrefix}cc"'
-  '';
-
-  pythonInterpreter =
-    (python3.withPackages (
-      p: with p; [
-        numpy
-        matplotlib
-        python-can
-      ]
-    )).interpreter;
-
-  pythonScriptWrapper = writeShellScript pname ''
-    ${pythonInterpreter} "@out@/lib/scripts/@script@" "$@"
-  '';
-
-  # NB: We don't move the main entry point into `/bin`, or even symlink it,
-  # because it uses relative paths to find necessary modules. We could wrap but
-  # this is used 99% of the time as a service, so it's not worth the effort.
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/lib/klipper
-    cp -r ./* $out/lib/klipper
-
-    # Moonraker expects `config_examples` and `docs` to be available
-    # under `klipper_path`
-    cp -r $src/docs $out/lib/docs
-    cp -r $src/config $out/lib/config
-    cp -r $src/klippy $out/lib/klippy
-    mkdir -p $out/lib/scripts
-    cp -r $src/scripts/* $out/lib/scripts
-    cp $src/lib/katapult/flashtool.py $out/lib/scripts/flash_can.py
-
-    # Add version information. For the normal procedure see https://www.klipper3d.org/Packaging.html#versioning
-    # This is done like this because scripts/make_version.py is not available when sourceRoot is set to "${src.name}/klippy"
-    echo "${version}-NixOS" > $out/lib/klipper/.version
-
-    mkdir -p $out/bin
-    chmod 755 $out/lib/klipper/klippy.py
-    makeWrapper $out/lib/klipper/klippy.py $out/bin/klippy --chdir $out/lib/klipper
-
-    substitute "$pythonScriptWrapper" "$out/bin/klipper-calibrate-shaper" \
-      --subst-var "out" \
-      --subst-var-by "script" "calibrate_shaper.py"
-    chmod 755 "$out/bin/klipper-calibrate-shaper"
-
-    substitute "$pythonScriptWrapper" "$out/bin/klipper-canbus-query" \
-      --subst-var "out" \
-      --subst-var-by "script" "canbus_query.py"
-    chmod 755 "$out/bin/klipper-canbus-query"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = meta.homepage;
-    tagPrefix = "v";
-  };
-
-  meta = {
-    description = "Klipper 3D printer firmware";
-    mainProgram = "klippy";
-    homepage = "https://github.com/Klipper3d/klipper";
-    maintainers = with lib.maintainers; [
-      lovesegfault
-      zhaofengli
-      cab404
-    ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Only;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26402e329522..6d93e2e85bb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1614,8 +1614,6 @@ with pkgs;
 
   klaus = with python3Packages; toPythonApplication klaus;
 
-  klipper = callPackage ../servers/klipper { };
-
   klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
 
   klipper-flash = callPackage ../servers/klipper/klipper-flash.nix { flashDevice = "/dev/null"; };
