From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libiniput: move to by-name
Date: Fri, 06 Nov 2026 19:16:40 +0000
Message-ID: <584133.patch.0af0445ac043@nixpkgs.nixlore.dev>
In-Reply-To: <584133@nixpkgs.nixlore.dev>
References: <584133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584133/commits/0af0445ac043bb135d824845db551cfbc70042ec
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libinput/package.nix          | 174 ++++++++++++++++++
 .../libraries/libinput/default.nix            | 174 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 174 insertions(+), 178 deletions(-)
 create mode 100644 pkgs/by-name/li/libinput/package.nix
 delete mode 100644 pkgs/development/libraries/libinput/default.nix

diff --git a/pkgs/by-name/li/libinput/package.nix b/pkgs/by-name/li/libinput/package.nix
new file mode 100644
index 000000000000..86f6e6d4d501
--- /dev/null
+++ b/pkgs/by-name/li/libinput/package.nix
@@ -0,0 +1,174 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  gitUpdater,
+  pkg-config,
+  meson,
+  ninja,
+  libevdev,
+  mtdev,
+  udev,
+  wacomSupport ? stdenv.hostPlatform.isLinux,
+  libwacom,
+  documentationSupport ? false,
+  doxygen,
+  graphviz-nox,
+  runCommand,
+  eventGUISupport ? false,
+  cairo,
+  glib,
+  gtk3,
+  luaSupport ? true,
+  lua5_4,
+  testsSupport ? false,
+  check,
+  valgrind,
+  python3,
+  nixosTests,
+  wayland-scanner,
+  udevCheckHook,
+  epoll-shim,
+  libudev-devd,
+}:
+
+let
+  sphinx-build =
+    let
+      env = python3.withPackages (
+        pp: with pp; [
+          sphinx
+          recommonmark
+          sphinx-rtd-theme
+        ]
+      );
+    in
+    # Expose only the sphinx-build binary to avoid contaminating
+    # everything with Sphinx’s Python environment.
+    runCommand "sphinx-build" { } ''
+      mkdir -p "$out/bin"
+      ln -s "${env}/bin/sphinx-build" "$out/bin"
+    '';
+in
+
+stdenv.mkDerivation rec {
+  pname = "libinput";
+  version = "1.31.3";
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
+
+  propagatedBuildOutputs = [ "out" ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "libinput";
+    repo = "libinput";
+    rev = version;
+    hash = "sha256-2l+YGD1AFTwJRouMg0d3nQX+2me6A4yOB4g2WE2H//g=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    udevCheckHook
+  ]
+  ++ lib.optionals documentationSupport [
+    doxygen
+    graphviz-nox
+    sphinx-build
+  ];
+
+  buildInputs = [
+    libevdev
+    mtdev
+    (python3.withPackages (
+      pp: with pp; [
+        pp.libevdev # already in scope
+        pyudev
+        pyyaml
+        setuptools
+      ]
+    ))
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    epoll-shim
+  ]
+  ++ lib.optionals wacomSupport [
+    libwacom
+  ]
+  ++ lib.optionals luaSupport [
+    lua5_4
+  ]
+  ++ lib.optionals eventGUISupport [
+    # GUI event viewer
+    cairo
+    glib
+    gtk3
+    wayland-scanner
+  ];
+
+  propagatedBuildInputs =
+    lib.optional stdenv.hostPlatform.isLinux udev
+    ++ lib.optional stdenv.hostPlatform.isFreeBSD libudev-devd;
+
+  nativeCheckInputs = [
+    check
+    valgrind
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "documentation" documentationSupport)
+    (lib.mesonBool "debug-gui" eventGUISupport)
+    (lib.mesonBool "tests" testsSupport)
+    (lib.mesonBool "libwacom" wacomSupport)
+    (lib.mesonEnable "lua-plugins" luaSupport)
+    "--sysconfdir=/etc"
+    "--libexecdir=${placeholder "bin"}/libexec"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isBSD [
+    "-Depoll-dir=${epoll-shim}"
+  ];
+
+  doCheck = testsSupport && stdenv.hostPlatform == stdenv.buildPlatform;
+
+  doInstallCheck = true;
+
+  postPatch = ''
+    patchShebangs \
+      test/symbols-leak-test \
+      test/check-leftover-udev-rules.sh \
+      test/helper-copy-and-exec-from-tmp.sh
+
+    # Don't create an empty directory under /etc.
+    sed -i "/install_emptydir(dir_etc \/ 'libinput')/d" meson.build
+  '';
+
+  passthru = {
+    tests = {
+      libinput-module = nixosTests.libinput;
+    };
+    updateScript = gitUpdater {
+      patchlevel-unstable = true;
+    };
+  };
+
+  meta = {
+    description = "Handles input devices in Wayland compositors and provides a generic X.Org input driver";
+    mainProgram = "libinput";
+    homepage = "https://www.freedesktop.org/wiki/Software/libinput/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    maintainers = [ ];
+    teams = [ lib.teams.freedesktop ];
+    changelog = "https://gitlab.freedesktop.org/libinput/libinput/-/releases/${version}";
+    badPlatforms = [
+      # Mandatory shared library.
+      lib.systems.inspect.platformPatterns.isStatic
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
deleted file mode 100644
index 924696025cf1..000000000000
--- a/pkgs/development/libraries/libinput/default.nix
+++ /dev/null
@@ -1,174 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  gitUpdater,
-  pkg-config,
-  meson,
-  ninja,
-  libevdev,
-  mtdev,
-  udev,
-  wacomSupport ? stdenv.hostPlatform.isLinux,
-  libwacom,
-  documentationSupport ? false,
-  doxygen,
-  graphviz,
-  runCommand,
-  eventGUISupport ? false,
-  cairo,
-  glib,
-  gtk3,
-  luaSupport ? true,
-  lua5_4,
-  testsSupport ? false,
-  check,
-  valgrind,
-  python3,
-  nixosTests,
-  wayland-scanner,
-  udevCheckHook,
-  epoll-shim,
-  libudev-devd,
-}:
-
-let
-  sphinx-build =
-    let
-      env = python3.withPackages (
-        pp: with pp; [
-          sphinx
-          recommonmark
-          sphinx-rtd-theme
-        ]
-      );
-    in
-    # Expose only the sphinx-build binary to avoid contaminating
-    # everything with Sphinx’s Python environment.
-    runCommand "sphinx-build" { } ''
-      mkdir -p "$out/bin"
-      ln -s "${env}/bin/sphinx-build" "$out/bin"
-    '';
-in
-
-stdenv.mkDerivation rec {
-  pname = "libinput";
-  version = "1.31.3";
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-  ];
-
-  propagatedBuildOutputs = [ "out" ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "libinput";
-    repo = "libinput";
-    rev = version;
-    hash = "sha256-2l+YGD1AFTwJRouMg0d3nQX+2me6A4yOB4g2WE2H//g=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    udevCheckHook
-  ]
-  ++ lib.optionals documentationSupport [
-    doxygen
-    graphviz
-    sphinx-build
-  ];
-
-  buildInputs = [
-    libevdev
-    mtdev
-    (python3.withPackages (
-      pp: with pp; [
-        pp.libevdev # already in scope
-        pyudev
-        pyyaml
-        setuptools
-      ]
-    ))
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
-    epoll-shim
-  ]
-  ++ lib.optionals wacomSupport [
-    libwacom
-  ]
-  ++ lib.optionals luaSupport [
-    lua5_4
-  ]
-  ++ lib.optionals eventGUISupport [
-    # GUI event viewer
-    cairo
-    glib
-    gtk3
-    wayland-scanner
-  ];
-
-  propagatedBuildInputs =
-    lib.optional stdenv.hostPlatform.isLinux udev
-    ++ lib.optional stdenv.hostPlatform.isFreeBSD libudev-devd;
-
-  nativeCheckInputs = [
-    check
-    valgrind
-  ];
-
-  mesonFlags = [
-    (lib.mesonBool "documentation" documentationSupport)
-    (lib.mesonBool "debug-gui" eventGUISupport)
-    (lib.mesonBool "tests" testsSupport)
-    (lib.mesonBool "libwacom" wacomSupport)
-    (lib.mesonEnable "lua-plugins" luaSupport)
-    "--sysconfdir=/etc"
-    "--libexecdir=${placeholder "bin"}/libexec"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isBSD [
-    "-Depoll-dir=${epoll-shim}"
-  ];
-
-  doCheck = testsSupport && stdenv.hostPlatform == stdenv.buildPlatform;
-
-  doInstallCheck = true;
-
-  postPatch = ''
-    patchShebangs \
-      test/symbols-leak-test \
-      test/check-leftover-udev-rules.sh \
-      test/helper-copy-and-exec-from-tmp.sh
-
-    # Don't create an empty directory under /etc.
-    sed -i "/install_emptydir(dir_etc \/ 'libinput')/d" meson.build
-  '';
-
-  passthru = {
-    tests = {
-      libinput-module = nixosTests.libinput;
-    };
-    updateScript = gitUpdater {
-      patchlevel-unstable = true;
-    };
-  };
-
-  meta = {
-    description = "Handles input devices in Wayland compositors and provides a generic X.Org input driver";
-    mainProgram = "libinput";
-    homepage = "https://www.freedesktop.org/wiki/Software/libinput/";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
-    maintainers = [ ];
-    teams = [ lib.teams.freedesktop ];
-    changelog = "https://gitlab.freedesktop.org/libinput/libinput/-/releases/${version}";
-    badPlatforms = [
-      # Mandatory shared library.
-      lib.systems.inspect.platformPatterns.isStatic
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a37f59f0636f..5a59f94e57e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5805,10 +5805,6 @@ with pkgs;
 
   libidn2 = callPackage ../development/libraries/libidn2 { };
 
-  libinput = callPackage ../development/libraries/libinput {
-    graphviz = graphviz-nox;
-  };
-
   # also known as libturbojpeg
   libjpeg = libjpeg_turbo;
   libjpeg8 = libjpeg_turbo.override { enableJpeg8 = true; };
