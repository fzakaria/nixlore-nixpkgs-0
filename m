From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libtorrent-rasterbar-2_1_x: init at 2.1.2
Date: Sat, 05 Sep 2026 16:06:06 +0000
Message-ID: <560248.patch.5272dac3a18c@nixpkgs.nixlore.dev>
In-Reply-To: <560248@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248/commits/5272dac3a18cf74a32991af17312d39bb4478016
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libtorrent-rasterbar-2_1_x/package.nix | 99 +++++++++++++++++++
 .../python-destdir.patch                      | 13 +++
 2 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
 create mode 100644 pkgs/by-name/li/libtorrent-rasterbar-2_1_x/python-destdir.patch

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
new file mode 100644
index 000000000000..246f1326963d
--- /dev/null
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  boost,
+  fetchFromGitHub,
+  cmake,
+  openssl,
+  python3,
+  nix-update-script,
+}:
+
+let
+  # Make sure we override python, so the correct version is chosen
+  boostPython = boost.override {
+    enablePython = true;
+    python = python3;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtorrent-rasterbar";
+  version = "2.1.2";
+
+  src = fetchFromGitHub {
+    owner = "arvidn";
+    repo = "libtorrent";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-z2G4T+eJQjFspOIyOo8pz+CgNYJT2MByegoSjok/FeM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  buildInputs = [
+    boostPython
+    openssl
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    ./python-destdir.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace cmake/Modules/GeneratePkgConfig/target-compile-settings.cmake.in \
+      --replace-fail \
+        'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")' \
+        'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")
+         set(_INSTALL_FULL_LIBDIR "@CMAKE_INSTALL_FULL_LIBDIR@")' \
+      --replace-fail \
+        'set(_INSTALL_INCLUDEDIR "@CMAKE_INSTALL_INCLUDEDIR@")' \
+        'set(_INSTALL_INCLUDEDIR "@CMAKE_INSTALL_FULL_INCLUDEDIR@")'
+
+    substituteInPlace cmake/Modules/GeneratePkgConfig/pkg-config.cmake.in \
+      --replace-fail '$'{prefix}/@_INSTALL_LIBDIR@ @_INSTALL_FULL_LIBDIR@
+  '';
+
+  postInstall = ''
+    moveToOutput "include" "$dev"
+    moveToOutput "lib/${python3.libPrefix}" "$python"
+
+    pc="$(find "$out" -type f -name 'libtorrent-rasterbar.pc' -print -quit)"
+
+    substituteInPlace "$pc" \
+      --replace-fail "$out/$dev" "$dev"
+
+    mkdir -p "$dev/lib/pkgconfig"
+    mv "$pc" "$dev/lib/pkgconfig/libtorrent-rasterbar.pc"
+  '';
+
+  postFixup = ''
+    substituteInPlace "$dev/lib/cmake/LibtorrentRasterbar/LibtorrentRasterbarTargets-release.cmake" \
+      --replace-fail "\''${_IMPORT_PREFIX}/lib" "$out/lib"
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+    "python"
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "python-bindings" true)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://libtorrent.org/";
+    description = "Efficient feature complete C++ bittorrent implementation";
+    changelog = "https://github.com/arvidn/libtorrent/blob/${finalAttrs.src.tag}/ChangeLog";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/python-destdir.patch b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/python-destdir.patch
new file mode 100644
index 000000000000..d1965bd1fa7a
--- /dev/null
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/python-destdir.patch
@@ -0,0 +1,13 @@
+diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
+index 4e8ee816b..ff1981d84 100644
+--- a/bindings/python/CMakeLists.txt
++++ b/bindings/python/CMakeLists.txt
+@@ -106,7 +106,7 @@ endif()
+ message(STATUS "Python 3 site packages: ${_PYTHON3_SITE_ARCH}")
+ message(STATUS "Python 3 extension suffix: ${Python3_SOABI}")
+ 
+-install(TARGETS python-libtorrent DESTINATION "${_PYTHON3_SITE_ARCH}")
++install(TARGETS python-libtorrent DESTINATION "\$ENV{DESTDIR}${_PYTHON3_SITE_ARCH}")
+ 
+ if (python-egg-info)
+ 	set(SETUP_PY_IN "${CMAKE_CURRENT_SOURCE_DIR}/setup.py.cmake.in")
