From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gns3-server,gns3-gui: migrate to pkgs/by-name
Date: Sun, 18 Jan 2026 20:31:50 +0000
Message-ID: <481421.patch.6d3f640b11fe@nixpkgs.nixlore.dev>
In-Reply-To: <481421@nixpkgs.nixlore.dev>
References: <481421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481421/commits/6d3f640b11fe981464426b122ace10798b38e0e1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/default.nix |  39 -------
 pkgs/applications/networking/gns3/gui.nix     |  89 --------------
 pkgs/applications/networking/gns3/server.nix  | 110 ------------------
 pkgs/by-name/gn/gns3-gui/package.nix          |  82 +++++++++++++
 pkgs/by-name/gn/gns3-server/package.nix       | 104 +++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   3 -
 7 files changed, 187 insertions(+), 241 deletions(-)
 delete mode 100644 pkgs/applications/networking/gns3/default.nix
 delete mode 100644 pkgs/applications/networking/gns3/gui.nix
 delete mode 100644 pkgs/applications/networking/gns3/server.nix
 create mode 100644 pkgs/by-name/gn/gns3-gui/package.nix
 create mode 100644 pkgs/by-name/gn/gns3-server/package.nix

diff --git a/pkgs/applications/networking/gns3/default.nix b/pkgs/applications/networking/gns3/default.nix
deleted file mode 100644
index 45f160931758..000000000000
--- a/pkgs/applications/networking/gns3/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  callPackage,
-  libsForQt5,
-}:
-
-let
-  mkGui =
-    args:
-    callPackage (import ./gui.nix args) {
-      inherit (libsForQt5) wrapQtAppsHook;
-    };
-
-  mkServer = args: callPackage (import ./server.nix args) { };
-in
-{
-  guiStable = mkGui {
-    channel = "stable";
-    version = "2.2.55";
-    hash = "sha256-6jblQakNpoSQXfy5pU68Aedg661VcwpqQilvqOV15pQ=";
-  };
-
-  guiPreview = mkGui {
-    channel = "stable";
-    version = "2.2.55";
-    hash = "sha256-6jblQakNpoSQXfy5pU68Aedg661VcwpqQilvqOV15pQ=";
-  };
-
-  serverStable = mkServer {
-    channel = "stable";
-    version = "2.2.55";
-    hash = "sha256-o04RrHYsa5sWYUBDLJ5xgcK4iJK8CfZ4YdAiZ4eV/o4=";
-  };
-
-  serverPreview = mkServer {
-    channel = "stable";
-    version = "2.2.55";
-    hash = "sha256-o04RrHYsa5sWYUBDLJ5xgcK4iJK8CfZ4YdAiZ4eV/o4=";
-  };
-}
diff --git a/pkgs/applications/networking/gns3/gui.nix b/pkgs/applications/networking/gns3/gui.nix
deleted file mode 100644
index ef9eb9cda64b..000000000000
--- a/pkgs/applications/networking/gns3/gui.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  channel,
-  version,
-  hash,
-}:
-
-{
-  fetchFromGitHub,
-  gns3-gui,
-  lib,
-  python3Packages,
-  qt5,
-  testers,
-  wrapQtAppsHook,
-}:
-
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      pyqt5 = prev.pyqt5.override { withWebSockets = true; };
-    }
-  );
-in
-pythonPackages.buildPythonApplication rec {
-  pname = "gns3-gui";
-  inherit version;
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    inherit hash;
-    owner = "GNS3";
-    repo = "gns3-gui";
-    tag = "v${version}";
-  };
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  build-system = with pythonPackages; [ setuptools ];
-
-  propagatedBuildInputs = [ qt5.qtwayland ];
-
-  dependencies = with pythonPackages; [
-    distro
-    jsonschema
-    psutil
-    pyqt5
-    sentry-sdk
-    setuptools
-    sip
-    truststore
-  ];
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    wrapQtApp "$out/bin/gns3"
-  '';
-
-  doCheck = true;
-
-  checkInputs = with pythonPackages; [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
-    export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
-    export QT_QPA_PLATFORM=offscreen
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = gns3-gui;
-    command = "${lib.getExe gns3-gui} --version";
-  };
-
-  meta = {
-    description = "Graphical Network Simulator 3 GUI (${channel} release)";
-    longDescription = ''
-      Graphical user interface for controlling the GNS3 network simulator. This
-      requires access to a local or remote GNS3 server (it's recommended to
-      download the official GNS3 VM).
-    '';
-    homepage = "https://www.gns3.com/";
-    changelog = "https://github.com/GNS3/gns3-gui/releases/tag/v${version}";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ anthonyroussel ];
-    mainProgram = "gns3";
-  };
-}
diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
deleted file mode 100644
index 00d84dddfd9d..000000000000
--- a/pkgs/applications/networking/gns3/server.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  channel,
-  version,
-  hash,
-}:
-
-{
-  fetchFromGitHub,
-  gns3-server,
-  lib,
-  nixosTests,
-  pkgsStatic,
-  python3Packages,
-  stdenv,
-  testers,
-  util-linux,
-}:
-
-python3Packages.buildPythonApplication {
-  pname = "gns3-server";
-  inherit version;
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    inherit hash;
-    owner = "GNS3";
-    repo = "gns3-server";
-    tag = "v${version}";
-  };
-
-  # GNS3 2.3.26 requires a static BusyBox for the Docker integration
-  prePatch = ''
-    cp ${pkgsStatic.busybox}/bin/busybox gns3server/compute/docker/resources/bin/busybox
-  '';
-
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies = with python3Packages; [
-    aiofiles
-    aiohttp
-    aiohttp-cors
-    async-generator
-    distro
-    jinja2
-    jsonschema
-    multidict
-    platformdirs
-    prompt-toolkit
-    psutil
-    py-cpuinfo
-    sentry-sdk
-    truststore
-    yarl
-  ];
-
-  postInstall = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
-    rm $out/bin/gns3loopback
-  '';
-
-  # util-linux (script program) is required for Docker support
-  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ util-linux ]}" ];
-
-  doCheck = true;
-
-  # Otherwise tests will fail to create directory
-  # Permission denied: '/homeless-shelter'
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  checkInputs = with python3Packages; [
-    pytest-aiohttp
-    pytest-rerunfailures
-    pytestCheckHook
-  ];
-
-  pytestFlags = [
-    # Rerun failed tests up to three times (flaky tests)
-    "--reruns=3"
-  ];
-
-  disabledTestPaths = [
-    # fails on ofborg because of lack of cpu vendor information
-    "tests/controller/gns3vm/test_virtualbox_gns3_vm.py::test_cpu_vendor_id"
-    "tests/controller/test_project.py"
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests) gns3-server;
-    version = testers.testVersion {
-      package = gns3-server;
-      command = "${lib.getExe gns3-server} --version";
-    };
-  };
-
-  meta = {
-    description = "Graphical Network Simulator 3 server (${channel} release)";
-    longDescription = ''
-      The GNS3 server manages emulators such as Dynamips, VirtualBox or
-      Qemu/KVM. Clients like the GNS3 GUI control the server using a HTTP REST
-      API.
-    '';
-    homepage = "https://www.gns3.com/";
-    changelog = "https://github.com/GNS3/gns3-server/releases/tag/v${version}";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ anthonyroussel ];
-    mainProgram = "gns3server";
-  };
-}
diff --git a/pkgs/by-name/gn/gns3-gui/package.nix b/pkgs/by-name/gn/gns3-gui/package.nix
new file mode 100644
index 000000000000..425e11842c00
--- /dev/null
+++ b/pkgs/by-name/gn/gns3-gui/package.nix
@@ -0,0 +1,82 @@
+{
+  fetchFromGitHub,
+  gns3-gui,
+  lib,
+  python3Packages,
+  qt5,
+  testers,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      pyqt5 = prev.pyqt5.override { withWebSockets = true; };
+    }
+  );
+in
+pythonPackages.buildPythonApplication rec {
+  pname = "gns3-gui";
+  version = "2.2.55";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "GNS3";
+    repo = "gns3-gui";
+    tag = "v${version}";
+    hash = "sha256-6jblQakNpoSQXfy5pU68Aedg661VcwpqQilvqOV15pQ";
+  };
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  build-system = with pythonPackages; [ setuptools ];
+
+  propagatedBuildInputs = [ qt5.qtwayland ];
+
+  dependencies = with pythonPackages; [
+    distro
+    jsonschema
+    psutil
+    pyqt5
+    sentry-sdk
+    setuptools
+    sip
+    truststore
+  ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  doCheck = true;
+
+  checkInputs = with pythonPackages; [ pytestCheckHook ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
+    export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = gns3-gui;
+    command = "${lib.getExe gns3-gui} --version";
+  };
+
+  meta = {
+    description = "Graphical Network Simulator 3 GUI";
+    longDescription = ''
+      Graphical user interface for controlling the GNS3 network simulator. This
+      requires access to a local or remote GNS3 server (it's recommended to
+      download the official GNS3 VM).
+    '';
+    homepage = "https://www.gns3.com/";
+    changelog = "https://github.com/GNS3/gns3-gui/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+    mainProgram = "gns3";
+  };
+}
diff --git a/pkgs/by-name/gn/gns3-server/package.nix b/pkgs/by-name/gn/gns3-server/package.nix
new file mode 100644
index 000000000000..cef09de058eb
--- /dev/null
+++ b/pkgs/by-name/gn/gns3-server/package.nix
@@ -0,0 +1,104 @@
+{
+  fetchFromGitHub,
+  gns3-server,
+  lib,
+  nixosTests,
+  pkgsStatic,
+  python3Packages,
+  stdenv,
+  testers,
+  util-linux,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gns3-server";
+  version = "2.2.55";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "GNS3";
+    repo = "gns3-server";
+    tag = "v${version}";
+    hash = "sha256-o04RrHYsa5sWYUBDLJ5xgcK4iJK8CfZ4YdAiZ4eV/o4=";
+  };
+
+  # GNS3 2.3.26 requires a static BusyBox for the Docker integration
+  prePatch = ''
+    cp ${pkgsStatic.busybox}/bin/busybox gns3server/compute/docker/resources/bin/busybox
+  '';
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    aiofiles
+    aiohttp
+    aiohttp-cors
+    async-generator
+    distro
+    jinja2
+    jsonschema
+    multidict
+    platformdirs
+    prompt-toolkit
+    psutil
+    py-cpuinfo
+    sentry-sdk
+    truststore
+    yarl
+  ];
+
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+    rm $out/bin/gns3loopback
+  '';
+
+  # util-linux (script program) is required for Docker support
+  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ util-linux ]}" ];
+
+  doCheck = true;
+
+  # Otherwise tests will fail to create directory
+  # Permission denied: '/homeless-shelter'
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  checkInputs = with python3Packages; [
+    pytest-aiohttp
+    pytest-rerunfailures
+    pytestCheckHook
+  ];
+
+  pytestFlags = [
+    # Rerun failed tests up to three times (flaky tests)
+    "--reruns=3"
+  ];
+
+  disabledTestPaths = [
+    # fails on ofborg because of lack of cpu vendor information
+    "tests/controller/gns3vm/test_virtualbox_gns3_vm.py::test_cpu_vendor_id"
+    "tests/controller/test_project.py"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) gns3-server;
+    version = testers.testVersion {
+      package = gns3-server;
+      command = "${lib.getExe gns3-server} --version";
+    };
+  };
+
+  meta = {
+    description = "Graphical Network Simulator 3 server";
+    longDescription = ''
+      The GNS3 server manages emulators such as Dynamips, VirtualBox or
+      Qemu/KVM. Clients like the GNS3 GUI control the server using a HTTP REST
+      API.
+    '';
+    homepage = "https://www.gns3.com/";
+    changelog = "https://github.com/GNS3/gns3-server/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+    mainProgram = "gns3server";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 479af8a8f89e..408ed6ed3129 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -743,6 +743,7 @@ mapAliases {
   gnome-passwordsafe = throw "'gnome-passwordsafe' has been renamed to/replaced by 'gnome-secrets'"; # Converted to throw 2025-10-27
   gnome-recipes = throw "'gnome-recipes' has been removed due to lack of upstream maintenance and dependency on insecure libraries"; # Added 2025-09-06
   gnome-resources = throw "'gnome-resources' has been renamed to/replaced by 'resources'"; # Converted to throw 2025-10-27
+  gns3Packages = throw "'gns3Packages' has been removed. Use 'gns3-gui' and 'gns3-server' instead."; # Added 2026-01-18
   gnu-cobol = throw "'gnu-cobol' has been renamed to/replaced by 'gnucobol'"; # Converted to throw 2025-10-27
   gnubik = throw "'gnubik' has been removed due to lack of maintenance upstream and its dependency on GTK 2"; # Added 2025-09-16
   go-thumbnailer = throw "'go-thumbnailer' has been renamed to/replaced by 'thud'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18999d08e654..7ad2e01c4d78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6945,9 +6945,6 @@ with pkgs;
 
   #GMP ex-satellite, so better keep it near gmp
   # A GMP fork
-  gns3Packages = recurseIntoAttrs (callPackage ../applications/networking/gns3 { });
-  gns3-gui = gns3Packages.guiStable;
-  gns3-server = gns3Packages.serverStable;
 
   gobject-introspection = callPackage ../development/libraries/gobject-introspection/wrapper.nix { };
 
