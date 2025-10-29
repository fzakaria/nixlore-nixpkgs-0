From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] synergy: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:02 +0000
Message-ID: <456661.patch.ea3677e44dae@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/ea3677e44dae8e0909829edef2d447eb4e8635c5
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../synergy/darwin-non-static-openssl.patch   |  14 --
 pkgs/applications/misc/synergy/default.nix    | 149 ------------------
 .../synergy/darwin-non-static-openssl.patch   |  14 ++
 pkgs/by-name/sy/synergy/package.nix           | 147 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 161 insertions(+), 165 deletions(-)
 delete mode 100644 pkgs/applications/misc/synergy/darwin-non-static-openssl.patch
 delete mode 100644 pkgs/applications/misc/synergy/default.nix
 create mode 100644 pkgs/by-name/sy/synergy/darwin-non-static-openssl.patch
 create mode 100644 pkgs/by-name/sy/synergy/package.nix

diff --git a/pkgs/applications/misc/synergy/darwin-non-static-openssl.patch b/pkgs/applications/misc/synergy/darwin-non-static-openssl.patch
deleted file mode 100644
index b886f51e725f..000000000000
--- a/pkgs/applications/misc/synergy/darwin-non-static-openssl.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 63764a75..46db60f4 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -339,9 +339,6 @@ endif()
- # Apple has to use static libraries because
- # "Use of the Apple-provided OpenSSL libraries by apps is strongly discouraged."
- # https://developer.apple.com/library/archive/documentation/Security/Conceptual/cryptoservices/SecureNetworkCommunicationAPIs/SecureNetworkCommunicationAPIs.html
--if(APPLE OR DEFINED ENV{SYNERGY_STATIC_OPENSSL})
--    set(OPENSSL_USE_STATIC_LIBS TRUE)
--endif()
- find_package(OpenSSL REQUIRED)
-
- #
diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
deleted file mode 100644
index 7fc41a067fcd..000000000000
--- a/pkgs/applications/misc/synergy/default.nix
+++ /dev/null
@@ -1,149 +0,0 @@
-{
-  withGUI ? true,
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-
-  cmake,
-  openssl,
-  pcre,
-  util-linux,
-  libselinux,
-  libsepol,
-  pkg-config,
-  gdk-pixbuf,
-  libnotify,
-  qttools,
-  libICE,
-  libSM,
-  libX11,
-  libxkbfile,
-  libXi,
-  libXtst,
-  libXrandr,
-  libXinerama,
-  xkeyboardconfig,
-  xinput,
-  avahi-compat,
-
-}:
-
-stdenv.mkDerivation rec {
-  pname = "synergy";
-  version = "1.14.6.19-stable";
-
-  src = fetchFromGitHub {
-    owner = "symless";
-    repo = "synergy-core";
-    rev = version;
-    hash = "sha256-0QqklfSsvcXh7I2jaHk82k0nY8gQOj9haA4WOjGqBqY=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Without this OpenSSL from nixpkgs is not detected
-    ./darwin-non-static-openssl.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace src/gui/src/SslCertificate.cpp \
-      --replace-fail 'kUnixOpenSslCommand[] = "openssl";' 'kUnixOpenSslCommand[] = "${openssl}/bin/openssl";'
-
-    substituteInPlace CMakeLists.txt cmake/Version.cmake src/gui/CMakeLists.txt \
-    --replace-fail "cmake_minimum_required (VERSION 3.4)" "cmake_minimum_required(VERSION 3.10)"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace src/lib/synergy/unix/AppUtilUnix.cpp \
-      --replace-fail "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboardconfig}/share/X11/xkb/rules/evdev.xml"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ]
-  ++ lib.optional withGUI wrapQtAppsHook;
-
-  buildInputs = [
-    qttools # Used for translations even when not building the GUI
-    openssl
-    pcre
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    util-linux
-    libselinux
-    libsepol
-    libICE
-    libSM
-    libX11
-    libXi
-    libXtst
-    libXrandr
-    libXinerama
-    libxkbfile
-    xinput
-    avahi-compat
-    gdk-pixbuf
-    libnotify
-  ];
-
-  # Silences many warnings
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-inconsistent-missing-override";
-
-  cmakeFlags =
-    lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF"
-    # NSFilenamesPboardType is deprecated in 10.14+
-    ++ lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_OSX_DEPLOYMENT_TARGET=${
-      if stdenv.hostPlatform.isAarch64 then "10.13" else stdenv.hostPlatform.darwinSdkVersion
-    }";
-
-  doCheck = true;
-
-  checkPhase = ''
-    runHook preCheck
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # filter out tests failing with sandboxing on darwin
-    export GTEST_FILTER=-ServerConfigTests.serverconfig_will_deem_equal_configs_with_same_cell_names:NetworkAddress.hostname_valid_parsing
-  ''
-  + ''
-    bin/unittests
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp bin/{synergyc,synergys,synergyd,syntool} $out/bin/
-  ''
-  + lib.optionalString withGUI ''
-    cp bin/synergy $out/bin/
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
-    cp ../res/synergy.svg $out/share/icons/hicolor/scalable/apps/
-    substitute ../res/synergy.desktop $out/share/applications/synergy.desktop \
-      --replace "/usr/bin" "$out/bin"
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin && withGUI) ''
-    mkdir -p $out/Applications
-    cp -r bundle/Synergy.app $out/Applications
-    ln -s $out/bin $out/Applications/Synergy.app/Contents/MacOS
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  dontWrapQtApps = lib.optional (!withGUI) true;
-
-  meta = {
-    description = "Share one mouse and keyboard between multiple computers";
-    homepage = "https://symless.com/synergy";
-    changelog = "https://github.com/symless/synergy-core/blob/${version}/ChangeLog";
-    mainProgram = lib.optionalString (!withGUI) "synergyc";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ talyz ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/sy/synergy/darwin-non-static-openssl.patch b/pkgs/by-name/sy/synergy/darwin-non-static-openssl.patch
new file mode 100644
index 000000000000..b886f51e725f
--- /dev/null
+++ b/pkgs/by-name/sy/synergy/darwin-non-static-openssl.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 63764a75..46db60f4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -339,9 +339,6 @@ endif()
+ # Apple has to use static libraries because
+ # "Use of the Apple-provided OpenSSL libraries by apps is strongly discouraged."
+ # https://developer.apple.com/library/archive/documentation/Security/Conceptual/cryptoservices/SecureNetworkCommunicationAPIs/SecureNetworkCommunicationAPIs.html
+-if(APPLE OR DEFINED ENV{SYNERGY_STATIC_OPENSSL})
+-    set(OPENSSL_USE_STATIC_LIBS TRUE)
+-endif()
+ find_package(OpenSSL REQUIRED)
+
+ #
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
new file mode 100644
index 000000000000..ca46b4721acc
--- /dev/null
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -0,0 +1,147 @@
+{
+  withGUI ? true,
+  stdenv,
+  lib,
+  fetchFromGitHub,
+
+  cmake,
+  openssl,
+  pcre,
+  util-linux,
+  libselinux,
+  libsepol,
+  pkg-config,
+  gdk-pixbuf,
+  libnotify,
+  libICE,
+  libSM,
+  libX11,
+  libxkbfile,
+  libXi,
+  libXtst,
+  libXrandr,
+  libXinerama,
+  xkeyboardconfig,
+  xinput,
+  avahi-compat,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "synergy";
+  version = "1.14.6.19-stable";
+
+  src = fetchFromGitHub {
+    owner = "symless";
+    repo = "synergy-core";
+    rev = version;
+    hash = "sha256-0QqklfSsvcXh7I2jaHk82k0nY8gQOj9haA4WOjGqBqY=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Without this OpenSSL from nixpkgs is not detected
+    ./darwin-non-static-openssl.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace src/gui/src/SslCertificate.cpp \
+      --replace-fail 'kUnixOpenSslCommand[] = "openssl";' 'kUnixOpenSslCommand[] = "${openssl}/bin/openssl";'
+
+    substituteInPlace CMakeLists.txt cmake/Version.cmake src/gui/CMakeLists.txt \
+    --replace-fail "cmake_minimum_required (VERSION 3.4)" "cmake_minimum_required(VERSION 3.10)"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src/lib/synergy/unix/AppUtilUnix.cpp \
+      --replace-fail "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboardconfig}/share/X11/xkb/rules/evdev.xml"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optional withGUI libsForQt5.wrapQtAppsHook;
+
+  buildInputs = [
+    libsForQt5.qttools # Used for translations even when not building the GUI
+    openssl
+    pcre
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    util-linux
+    libselinux
+    libsepol
+    libICE
+    libSM
+    libX11
+    libXi
+    libXtst
+    libXrandr
+    libXinerama
+    libxkbfile
+    xinput
+    avahi-compat
+    gdk-pixbuf
+    libnotify
+  ];
+
+  # Silences many warnings
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-inconsistent-missing-override";
+
+  cmakeFlags =
+    lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF"
+    # NSFilenamesPboardType is deprecated in 10.14+
+    ++ lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_OSX_DEPLOYMENT_TARGET=${
+      if stdenv.hostPlatform.isAarch64 then "10.13" else stdenv.hostPlatform.darwinSdkVersion
+    }";
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # filter out tests failing with sandboxing on darwin
+    export GTEST_FILTER=-ServerConfigTests.serverconfig_will_deem_equal_configs_with_same_cell_names:NetworkAddress.hostname_valid_parsing
+  ''
+  + ''
+    bin/unittests
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp bin/{synergyc,synergys,synergyd,syntool} $out/bin/
+  ''
+  + lib.optionalString withGUI ''
+    cp bin/synergy $out/bin/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
+    cp ../res/synergy.svg $out/share/icons/hicolor/scalable/apps/
+    substitute ../res/synergy.desktop $out/share/applications/synergy.desktop \
+      --replace "/usr/bin" "$out/bin"
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin && withGUI) ''
+    mkdir -p $out/Applications
+    cp -r bundle/Synergy.app $out/Applications
+    ln -s $out/bin $out/Applications/Synergy.app/Contents/MacOS
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  dontWrapQtApps = lib.optional (!withGUI) true;
+
+  meta = {
+    description = "Share one mouse and keyboard between multiple computers";
+    homepage = "https://symless.com/synergy";
+    changelog = "https://github.com/symless/synergy-core/blob/${version}/ChangeLog";
+    mainProgram = lib.optionalString (!withGUI) "synergyc";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ talyz ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19909903643e..6c4b22d8addc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12404,8 +12404,6 @@ with pkgs;
     systemdSupport = true;
   };
 
-  synergy = libsForQt5.callPackage ../applications/misc/synergy { };
-
   synergyWithoutGUI = synergy.override { withGUI = false; };
 
   tabbed = callPackage ../applications/window-managers/tabbed {
