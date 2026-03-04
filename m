From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffado,ffado-mixer: migrate to by-name
Date: Wed, 04 Mar 2026 01:35:22 +0000
Message-ID: <496431.patch.b7910c114700@nixpkgs.nixlore.dev>
In-Reply-To: <496431@nixpkgs.nixlore.dev>
References: <496431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496431/commits/b7910c114700deeda0b2a3438bc4f056d03f0d0a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffado-mixer/package.nix  |   7 ++
 pkgs/by-name/ff/ffado/package.nix        | 135 +++++++++++++++++++++++
 pkgs/os-specific/linux/ffado/default.nix | 135 -----------------------
 pkgs/top-level/all-packages.nix          |   2 -
 4 files changed, 142 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/ff/ffado-mixer/package.nix
 create mode 100644 pkgs/by-name/ff/ffado/package.nix
 delete mode 100644 pkgs/os-specific/linux/ffado/default.nix

diff --git a/pkgs/by-name/ff/ffado-mixer/package.nix b/pkgs/by-name/ff/ffado-mixer/package.nix
new file mode 100644
index 000000000000..40314ba49aac
--- /dev/null
+++ b/pkgs/by-name/ff/ffado-mixer/package.nix
@@ -0,0 +1,7 @@
+{
+  ffado,
+}:
+
+ffado.override {
+  withMixer = true;
+}
diff --git a/pkgs/by-name/ff/ffado/package.nix b/pkgs/by-name/ff/ffado/package.nix
new file mode 100644
index 000000000000..9a9a8b6dd7d3
--- /dev/null
+++ b/pkgs/by-name/ff/ffado/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenv,
+  argp-standalone,
+  dbus,
+  dbus_cplusplus,
+  fetchurl,
+  glibmm,
+  libavc1394,
+  libconfig,
+  libiec61883,
+  libraw1394,
+  libxmlxx3,
+  pkg-config,
+  python3,
+  scons,
+  which,
+  withMixer ? false,
+  qt5,
+  udevCheckHook,
+}:
+
+let
+  python = python3.withPackages (
+    pkgs:
+    with pkgs;
+    (
+      [
+        distutils
+      ]
+      ++ lib.optionals withMixer [
+        pyqt5
+        dbus-python
+      ]
+    )
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "ffado";
+  version = "2.4.9";
+
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "http://www.ffado.org/files/libffado-${version}.tgz";
+    hash = "sha256-xELFL60Ryv1VE7tOhGyFHxAchIT4karFRe0ZDo/U0Q8=";
+  };
+
+  prePatch = ''
+    substituteInPlace ./support/tools/ffado-diag.in \
+      --replace /lib/modules/ "/run/booted-system/kernel-modules/lib/modules/"
+
+    # prevent build tools from leaking into closure
+    substituteInPlace support/tools/SConscript --replace-fail \
+      'support/tools/ffado-diag --static' \
+      "echo '"'See `nix-store --query --tree ${placeholder "out"}`.'"'"
+  ''
+  + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # skip the CC sanity check, since that requires invoking cross-compiled binaries during build
+    substituteInPlace SConstruct \
+      --replace-fail 'conf.CompilerCheck()' 'True' \
+      --replace-fail "pkg-config" "$PKG_CONFIG"
+    substituteInPlace admin/pkgconfig.py \
+      --replace-fail "pkg-config" "$PKG_CONFIG"
+  '';
+
+  nativeBuildInputs = [
+    scons
+    pkg-config
+    which
+    udevCheckHook
+  ]
+  ++ lib.optionals withMixer [
+    python
+    python.pkgs.pyqt5
+    qt5.wrapQtAppsHook
+  ];
+
+  prefixKey = "PREFIX=";
+  sconsFlags = [
+    "CUSTOM_ENV=True" # tell SConstruct to use nixpkgs' CC/CXX/CFLAGS
+    "DETECT_USERSPACE_ENV=False"
+    "DEBUG=False"
+    "ENABLE_ALL=True"
+    "BUILD_TESTS=True"
+    "BUILD_MIXER=${if withMixer then "True" else "False"}"
+    "UDEVDIR=${placeholder "out"}/lib/udev/rules.d"
+    "PYPKGDIR=${placeholder "out"}/${python.sitePackages}"
+    "BINDIR=${placeholder "bin"}/bin"
+    "INCLUDEDIR=${placeholder "dev"}/include"
+    "PYTHON_INTERPRETER=${python.interpreter}"
+  ];
+
+  buildInputs = [
+    dbus
+    dbus_cplusplus
+    glibmm
+    libavc1394
+    libconfig
+    libiec61883
+    libraw1394
+    libxmlxx3
+    python
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isGnu) [
+    argp-standalone
+  ];
+
+  env = lib.optionalAttrs (!stdenv.hostPlatform.isGnu) {
+    NIX_LDFLAGS = "-largp";
+  };
+
+  enableParallelBuilding = true;
+  dontWrapQtApps = true;
+  strictDeps = true;
+  doInstallCheck = true;
+
+  preFixup = lib.optionalString withMixer ''
+    wrapQtApp "$bin/bin/ffado-mixer"
+  '';
+
+  meta = {
+    homepage = "http://www.ffado.org";
+    description = "FireWire audio drivers";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      michojel
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
deleted file mode 100644
index 9a9a8b6dd7d3..000000000000
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  lib,
-  stdenv,
-  argp-standalone,
-  dbus,
-  dbus_cplusplus,
-  fetchurl,
-  glibmm,
-  libavc1394,
-  libconfig,
-  libiec61883,
-  libraw1394,
-  libxmlxx3,
-  pkg-config,
-  python3,
-  scons,
-  which,
-  withMixer ? false,
-  qt5,
-  udevCheckHook,
-}:
-
-let
-  python = python3.withPackages (
-    pkgs:
-    with pkgs;
-    (
-      [
-        distutils
-      ]
-      ++ lib.optionals withMixer [
-        pyqt5
-        dbus-python
-      ]
-    )
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "ffado";
-  version = "2.4.9";
-
-  outputs = [
-    "out"
-    "bin"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "http://www.ffado.org/files/libffado-${version}.tgz";
-    hash = "sha256-xELFL60Ryv1VE7tOhGyFHxAchIT4karFRe0ZDo/U0Q8=";
-  };
-
-  prePatch = ''
-    substituteInPlace ./support/tools/ffado-diag.in \
-      --replace /lib/modules/ "/run/booted-system/kernel-modules/lib/modules/"
-
-    # prevent build tools from leaking into closure
-    substituteInPlace support/tools/SConscript --replace-fail \
-      'support/tools/ffado-diag --static' \
-      "echo '"'See `nix-store --query --tree ${placeholder "out"}`.'"'"
-  ''
-  + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # skip the CC sanity check, since that requires invoking cross-compiled binaries during build
-    substituteInPlace SConstruct \
-      --replace-fail 'conf.CompilerCheck()' 'True' \
-      --replace-fail "pkg-config" "$PKG_CONFIG"
-    substituteInPlace admin/pkgconfig.py \
-      --replace-fail "pkg-config" "$PKG_CONFIG"
-  '';
-
-  nativeBuildInputs = [
-    scons
-    pkg-config
-    which
-    udevCheckHook
-  ]
-  ++ lib.optionals withMixer [
-    python
-    python.pkgs.pyqt5
-    qt5.wrapQtAppsHook
-  ];
-
-  prefixKey = "PREFIX=";
-  sconsFlags = [
-    "CUSTOM_ENV=True" # tell SConstruct to use nixpkgs' CC/CXX/CFLAGS
-    "DETECT_USERSPACE_ENV=False"
-    "DEBUG=False"
-    "ENABLE_ALL=True"
-    "BUILD_TESTS=True"
-    "BUILD_MIXER=${if withMixer then "True" else "False"}"
-    "UDEVDIR=${placeholder "out"}/lib/udev/rules.d"
-    "PYPKGDIR=${placeholder "out"}/${python.sitePackages}"
-    "BINDIR=${placeholder "bin"}/bin"
-    "INCLUDEDIR=${placeholder "dev"}/include"
-    "PYTHON_INTERPRETER=${python.interpreter}"
-  ];
-
-  buildInputs = [
-    dbus
-    dbus_cplusplus
-    glibmm
-    libavc1394
-    libconfig
-    libiec61883
-    libraw1394
-    libxmlxx3
-    python
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isGnu) [
-    argp-standalone
-  ];
-
-  env = lib.optionalAttrs (!stdenv.hostPlatform.isGnu) {
-    NIX_LDFLAGS = "-largp";
-  };
-
-  enableParallelBuilding = true;
-  dontWrapQtApps = true;
-  strictDeps = true;
-  doInstallCheck = true;
-
-  preFixup = lib.optionalString withMixer ''
-    wrapQtApp "$bin/bin/ffado-mixer"
-  '';
-
-  meta = {
-    homepage = "http://www.ffado.org";
-    description = "FireWire audio drivers";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      michojel
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 788e8b7fd30f..4b138b42dcc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8602,8 +8602,6 @@ with pkgs;
 
   error-inject = recurseIntoAttrs (callPackages ../os-specific/linux/error-inject { });
 
-  ffado = callPackage ../os-specific/linux/ffado { };
-  ffado-mixer = callPackage ../os-specific/linux/ffado { withMixer = true; };
   libffado = ffado;
 
   freefall = callPackage ../os-specific/linux/freefall {
