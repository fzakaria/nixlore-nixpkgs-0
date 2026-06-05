From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: migrate to by-name
Date: Fri, 05 Jun 2026 11:49:37 +0000
Message-ID: <528371.patch.d0dcf543f3fa@nixpkgs.nixlore.dev>
In-Reply-To: <528371@nixpkgs.nixlore.dev>
References: <528371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528371/commits/d0dcf543f3fa8bc59527600d1bded88e81714f40
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../transmission/0001-Skip-bundle-fixup.patch |  61 -----
 .../networking/p2p/transmission/4.nix         | 258 ------------------
 pkgs/by-name/li/libtransmission_4/package.nix |   7 +
 .../by-name/tr/transmission_4-gtk/package.nix |   3 +
 .../by-name/tr/transmission_4-mac/package.nix |   3 +
 .../by-name/tr/transmission_4-qt5/package.nix |   3 +
 .../by-name/tr/transmission_4-qt6/package.nix |   3 +
 .../0001-Skip-bundle-fixup.patch              |  61 +++++
 pkgs/by-name/tr/transmission_4/package.nix    | 258 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |  14 -
 11 files changed, 339 insertions(+), 333 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/transmission/0001-Skip-bundle-fixup.patch
 delete mode 100644 pkgs/applications/networking/p2p/transmission/4.nix
 create mode 100644 pkgs/by-name/li/libtransmission_4/package.nix
 create mode 100644 pkgs/by-name/tr/transmission_4-gtk/package.nix
 create mode 100644 pkgs/by-name/tr/transmission_4-mac/package.nix
 create mode 100644 pkgs/by-name/tr/transmission_4-qt5/package.nix
 create mode 100644 pkgs/by-name/tr/transmission_4-qt6/package.nix
 create mode 100644 pkgs/by-name/tr/transmission_4/0001-Skip-bundle-fixup.patch
 create mode 100644 pkgs/by-name/tr/transmission_4/package.nix

diff --git a/pkgs/applications/networking/p2p/transmission/0001-Skip-bundle-fixup.patch b/pkgs/applications/networking/p2p/transmission/0001-Skip-bundle-fixup.patch
deleted file mode 100644
index 0289bfbd9d90..000000000000
--- a/pkgs/applications/networking/p2p/transmission/0001-Skip-bundle-fixup.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From a8122a78c496f09711e81c669ca3ee44c8df79f9 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Stanis=C5=82aw=20Pitucha?= <stan.pitucha@envato.com>
-Date: Fri, 27 Mar 2026 08:58:08 +1100
-Subject: [PATCH] Skip fixup; it's unnecessary for nixpkgs
-
----
- cmake/TrMacros.cmake | 38 --------------------------------------
- 1 file changed, 38 deletions(-)
-
-diff --git a/cmake/TrMacros.cmake b/cmake/TrMacros.cmake
-index 2efa8767c..cc17a47a5 100644
---- a/cmake/TrMacros.cmake
-+++ b/cmake/TrMacros.cmake
-@@ -376,44 +376,6 @@ function(tr_select_library LIBNAMES FUNCNAME DIRS OVAR)
- endfunction()
- 
- function(tr_fixup_bundle_item BUNDLE_DIR BUNDLE_ITEMS DEP_DIRS)
--    while(BUNDLE_ITEMS)
--        list(GET BUNDLE_ITEMS 0 ITEM)
--        list(REMOVE_AT BUNDLE_ITEMS 0)
--
--        set(ITEM_FULL_BUNDLE_PATH "${BUNDLE_DIR}/${ITEM}")
--        get_filename_component(ITEM_FULL_BUNDLE_DIR "${ITEM_FULL_BUNDLE_PATH}" PATH)
--
--        unset(ITEM_DEPS)
--        get_prerequisites("${ITEM_FULL_BUNDLE_PATH}" ITEM_DEPS 1 0 "${ITEM_FULL_BUNDLE_PATH}" "${DEP_DIRS}")
--
--        foreach(DEP IN LISTS ITEM_DEPS)
--            gp_resolve_item("${ITEM_FULL_BUNDLE_PATH}" "${DEP}" "${ITEM_FULL_BUNDLE_DIR}" "${DEP_DIRS}" DEP_FULL_PATH)
--
--            if(DEP_FULL_PATH MATCHES "[.]dylib$")
--                get_filename_component(DEP_NAME "${DEP_FULL_PATH}" NAME)
--                file(COPY "${DEP_FULL_PATH}" DESTINATION "${BUNDLE_DIR}/Contents/MacOS/")
--                set(DEP_BUNDLE_PATH "Contents/MacOS/${DEP_NAME}")
--            elseif(DEP_FULL_PATH MATCHES "^(.+)/(([^/]+[.]framework)/.+)$")
--                set(DEP_NAME "${CMAKE_MATCH_2}")
--                file(
--                    COPY "${CMAKE_MATCH_1}/${CMAKE_MATCH_3}"
--                    DESTINATION "${BUNDLE_DIR}/Contents/Frameworks/"
--                    PATTERN "Headers" EXCLUDE)
--                set(DEP_BUNDLE_PATH "Contents/Frameworks/${DEP_NAME}")
--            else()
--                message(FATAL_ERROR "Don't know how to fixup '${DEP_FULL_PATH}'")
--            endif()
--
--            execute_process(COMMAND install_name_tool -change "${DEP}" "@rpath/${DEP_NAME}" "${ITEM_FULL_BUNDLE_PATH}")
--
--            set(DEP_FULL_BUNDLE_PATH "${BUNDLE_DIR}/${DEP_BUNDLE_PATH}")
--            execute_process(COMMAND chmod u+w "${DEP_FULL_BUNDLE_PATH}")
--            execute_process(COMMAND install_name_tool -id "@rpath/${DEP_NAME}" "${DEP_FULL_BUNDLE_PATH}")
--
--            list(REMOVE_ITEM BUNDLE_ITEMS "${DEP_BUNDLE_PATH}")
--            list(APPEND BUNDLE_ITEMS "${DEP_BUNDLE_PATH}")
--        endforeach()
--    endwhile()
- endfunction()
- 
- function(tr_glib_compile_resources TGT NAME INPUT_DIR INPUT_FILE OUTPUT_FILE_BASE)
--- 
-2.51.2
-
diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
deleted file mode 100644
index 1b55b65e01b3..000000000000
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ /dev/null
@@ -1,258 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  python3,
-  openssl,
-  curl,
-  libevent,
-  inotify-tools,
-  systemd,
-  zlib,
-  rapidjson,
-  small,
-  libb64,
-  libutp,
-  libdeflate,
-  utf8cpp,
-  fast-float,
-  fmt,
-  libpsl,
-  miniupnpc,
-  dht,
-  libnatpmp,
-  # Build options
-  enableGTK3 ? false,
-  gtkmm3,
-  libpthread-stubs,
-  wrapGAppsHook3,
-  enableQt5 ? false,
-  enableQt6 ? false,
-  enableMac ? false,
-  qt5,
-  qt6Packages,
-  nixosTests,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  enableDaemon ? true,
-  enableCli ? true,
-  installLib ? false,
-  apparmorRulesFromClosure,
-  ibtool,
-  actool,
-  coreutils,
-  makeWrapper,
-}:
-
-let
-  inherit (lib) cmakeBool optionals optionalString;
-
-  apparmorRules = apparmorRulesFromClosure { name = "transmission-daemon"; } (
-    [
-      curl
-      libdeflate
-      libevent
-      libnatpmp
-      libpsl
-      miniupnpc
-      openssl
-      zlib
-    ]
-    ++ optionals enableSystemd [ systemd ]
-    ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ]
-  );
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "transmission";
-  version = "4.1.1";
-
-  src = fetchFromGitHub {
-    owner = "transmission";
-    repo = "transmission";
-    tag = finalAttrs.version;
-    hash = "sha256-c3BOQ25xWIj4bLDQDnfzw9ZyuPemyHrK2Ua0jbOSuOw=";
-    fetchSubmodules = true;
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  patches = [
-    ./0001-Skip-bundle-fixup.patch
-  ];
-
-  outputs = [
-    "out"
-  ]
-  ++ optionals stdenv.hostPlatform.isLinux [
-    "apparmor"
-  ];
-
-  # Remove once https://github.com/NixOS/nixpkgs/pull/508307 lands
-  # Stop clang trying to write in $HOME
-  env.CLANG_MODULE_CACHE_PATH = "/tmp/clang_module_cache";
-
-  cmakeFlags = [
-    (cmakeBool "ENABLE_CLI" enableCli)
-    (cmakeBool "ENABLE_DAEMON" enableDaemon)
-    (cmakeBool "ENABLE_GTK" enableGTK3)
-    (cmakeBool "ENABLE_MAC" enableMac)
-    (cmakeBool "ENABLE_QT" (enableQt5 || enableQt6))
-    (cmakeBool "INSTALL_LIB" installLib)
-    (cmakeBool "RUN_CLANG_TIDY" false)
-  ]
-  ++ optionals stdenv.hostPlatform.isDarwin [
-    # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
-    # we don't have a compatible-enough signing tool right now
-    "-DCODESIGN_EXECUTABLE=${lib.getExe' coreutils "true"}"
-    "-DACTOOL_EXECUTABLE=${lib.getExe actool}"
-  ];
-
-  postPatch = ''
-    # Clean third-party libraries to ensure system ones are used.
-    # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
-    pushd third-party
-    for f in *; do
-        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl|madler-crcany ]]; then
-            rm -r "$f"
-        fi
-    done
-    popd
-    rm \
-      cmake/FindFastFloat.cmake \
-      cmake/FindFmt.cmake \
-      cmake/FindRapidJSON.cmake \
-      cmake/FindSmall.cmake \
-      cmake/FindUtfCpp.cmake
-    # Upstream uses different config file name.
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'find_package(UtfCpp)' 'find_package(utf8cpp)'
-  ''
-  + optionalString (stdenv.hostPlatform.isDarwin && (enableQt5 || enableQt6)) ''
-    substituteInPlace qt/CMakeLists.txt \
-      --replace-fail \
-        'transmission::qt_impl)' \
-        'transmission::qt_impl "-framework AppKit" "-framework CoreGraphics")'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    python3
-  ]
-  ++ optionals enableGTK3 [ wrapGAppsHook3 ]
-  ++ optionals enableQt5 [ qt5.wrapQtAppsHook ]
-  ++ optionals enableQt6 [ qt6Packages.wrapQtAppsHook ]
-  ++ optionals enableMac [
-    ibtool
-    actool
-    makeWrapper
-  ];
-
-  buildInputs = [
-    curl
-    dht
-    fast-float
-    fmt
-    libb64
-    libdeflate
-    libevent
-    libnatpmp
-    libpsl
-    libutp
-    miniupnpc
-    openssl
-    rapidjson
-    small
-    utf8cpp
-    zlib
-  ]
-  ++ optionals enableQt5 (
-    with qt5;
-    [
-      qttools
-      qtbase
-    ]
-  )
-  ++ optionals enableQt6 (
-    with qt6Packages;
-    [
-      qttools
-      qtbase
-      qtsvg
-    ]
-  )
-  ++ optionals enableGTK3 [
-    gtkmm3
-    libpthread-stubs
-  ]
-  ++ optionals enableSystemd [ systemd ]
-  ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ];
-
-  postInstall =
-    optionalString stdenv.hostPlatform.isLinux ''
-      mkdir $apparmor
-      cat >$apparmor/bin.transmission-daemon <<EOF
-      abi <abi/4.0>,
-      include <tunables/global>
-      profile $out/bin/transmission-daemon {
-        include <abstractions/base>
-        include <abstractions/nameservice>
-        include <abstractions/ssl_certs>
-        include "${apparmorRules}"
-        @{PROC}/sys/kernel/random/uuid r,
-        @{PROC}/sys/vm/overcommit_memory r,
-        @{PROC}/@{pid}/environ r,
-        @{PROC}/@{pid}/mounts r,
-        /tmp/tr_session_id_* rwk,
-
-        $out/share/transmission/public_html/** r,
-
-        include if exists <local/bin.transmission-daemon>
-      }
-      EOF
-      install -Dm0444 -t $out/share/icons ../icons/hicolor_apps_scalable_transmission.svg
-    ''
-    + optionalString enableMac ''
-      makeWrapper $out/Applications/Transmission.app/Contents/MacOS/Transmission $out/bin/transmission-mac
-    '';
-
-  passthru.tests = {
-    apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
-    smoke-test = nixosTests.bittorrent;
-  };
-
-  meta = {
-    description = "Fast, easy and free BitTorrent client";
-    mainProgram =
-      if (enableQt5 || enableQt6) then
-        "transmission-qt"
-      else if enableGTK3 then
-        "transmission-gtk"
-      else if enableMac then
-        "transmission-mac"
-      else
-        "transmission-cli";
-    longDescription = ''
-      Transmission is a BitTorrent client which features a simple interface
-      on top of a cross-platform back-end.
-      Feature spotlight:
-        * Uses fewer resources than other clients
-        * Native Mac, GTK and Qt GUI clients
-        * Daemon ideal for servers, embedded systems, and headless use
-        * All these can be remote controlled by Web and Terminal clients
-        * Bluetack (PeerGuardian) blocklists with automatic updates
-        * Full encryption, DHT, and PEX support
-    '';
-    homepage = "https://www.transmissionbt.com/";
-    maintainers = with lib.maintainers; [ nyanloutre ];
-    license = with lib.licenses; [
-      gpl2Plus
-      mit
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/li/libtransmission_4/package.nix b/pkgs/by-name/li/libtransmission_4/package.nix
new file mode 100644
index 000000000000..28f48c830c03
--- /dev/null
+++ b/pkgs/by-name/li/libtransmission_4/package.nix
@@ -0,0 +1,7 @@
+{ transmission_4 }:
+
+transmission_4.override {
+  installLib = true;
+  enableDaemon = false;
+  enableCli = false;
+}
diff --git a/pkgs/by-name/tr/transmission_4-gtk/package.nix b/pkgs/by-name/tr/transmission_4-gtk/package.nix
new file mode 100644
index 000000000000..72e6ba4250fc
--- /dev/null
+++ b/pkgs/by-name/tr/transmission_4-gtk/package.nix
@@ -0,0 +1,3 @@
+{ transmission_4 }:
+
+transmission_4.override { enableGTK3 = true; }
diff --git a/pkgs/by-name/tr/transmission_4-mac/package.nix b/pkgs/by-name/tr/transmission_4-mac/package.nix
new file mode 100644
index 000000000000..771313b177fd
--- /dev/null
+++ b/pkgs/by-name/tr/transmission_4-mac/package.nix
@@ -0,0 +1,3 @@
+{ transmission_4 }:
+
+transmission_4.override { enableMac = true; }
diff --git a/pkgs/by-name/tr/transmission_4-qt5/package.nix b/pkgs/by-name/tr/transmission_4-qt5/package.nix
new file mode 100644
index 000000000000..e3352cf2d08c
--- /dev/null
+++ b/pkgs/by-name/tr/transmission_4-qt5/package.nix
@@ -0,0 +1,3 @@
+{ transmission_4 }:
+
+transmission_4.override { enableQt5 = true; }
diff --git a/pkgs/by-name/tr/transmission_4-qt6/package.nix b/pkgs/by-name/tr/transmission_4-qt6/package.nix
new file mode 100644
index 000000000000..bee8183b5abe
--- /dev/null
+++ b/pkgs/by-name/tr/transmission_4-qt6/package.nix
@@ -0,0 +1,3 @@
+{ transmission_4 }:
+
+transmission_4.override { enableQt6 = true; }
diff --git a/pkgs/by-name/tr/transmission_4/0001-Skip-bundle-fixup.patch b/pkgs/by-name/tr/transmission_4/0001-Skip-bundle-fixup.patch
new file mode 100644
index 000000000000..0289bfbd9d90
--- /dev/null
+++ b/pkgs/by-name/tr/transmission_4/0001-Skip-bundle-fixup.patch
@@ -0,0 +1,61 @@
+From a8122a78c496f09711e81c669ca3ee44c8df79f9 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Stanis=C5=82aw=20Pitucha?= <stan.pitucha@envato.com>
+Date: Fri, 27 Mar 2026 08:58:08 +1100
+Subject: [PATCH] Skip fixup; it's unnecessary for nixpkgs
+
+---
+ cmake/TrMacros.cmake | 38 --------------------------------------
+ 1 file changed, 38 deletions(-)
+
+diff --git a/cmake/TrMacros.cmake b/cmake/TrMacros.cmake
+index 2efa8767c..cc17a47a5 100644
+--- a/cmake/TrMacros.cmake
++++ b/cmake/TrMacros.cmake
+@@ -376,44 +376,6 @@ function(tr_select_library LIBNAMES FUNCNAME DIRS OVAR)
+ endfunction()
+ 
+ function(tr_fixup_bundle_item BUNDLE_DIR BUNDLE_ITEMS DEP_DIRS)
+-    while(BUNDLE_ITEMS)
+-        list(GET BUNDLE_ITEMS 0 ITEM)
+-        list(REMOVE_AT BUNDLE_ITEMS 0)
+-
+-        set(ITEM_FULL_BUNDLE_PATH "${BUNDLE_DIR}/${ITEM}")
+-        get_filename_component(ITEM_FULL_BUNDLE_DIR "${ITEM_FULL_BUNDLE_PATH}" PATH)
+-
+-        unset(ITEM_DEPS)
+-        get_prerequisites("${ITEM_FULL_BUNDLE_PATH}" ITEM_DEPS 1 0 "${ITEM_FULL_BUNDLE_PATH}" "${DEP_DIRS}")
+-
+-        foreach(DEP IN LISTS ITEM_DEPS)
+-            gp_resolve_item("${ITEM_FULL_BUNDLE_PATH}" "${DEP}" "${ITEM_FULL_BUNDLE_DIR}" "${DEP_DIRS}" DEP_FULL_PATH)
+-
+-            if(DEP_FULL_PATH MATCHES "[.]dylib$")
+-                get_filename_component(DEP_NAME "${DEP_FULL_PATH}" NAME)
+-                file(COPY "${DEP_FULL_PATH}" DESTINATION "${BUNDLE_DIR}/Contents/MacOS/")
+-                set(DEP_BUNDLE_PATH "Contents/MacOS/${DEP_NAME}")
+-            elseif(DEP_FULL_PATH MATCHES "^(.+)/(([^/]+[.]framework)/.+)$")
+-                set(DEP_NAME "${CMAKE_MATCH_2}")
+-                file(
+-                    COPY "${CMAKE_MATCH_1}/${CMAKE_MATCH_3}"
+-                    DESTINATION "${BUNDLE_DIR}/Contents/Frameworks/"
+-                    PATTERN "Headers" EXCLUDE)
+-                set(DEP_BUNDLE_PATH "Contents/Frameworks/${DEP_NAME}")
+-            else()
+-                message(FATAL_ERROR "Don't know how to fixup '${DEP_FULL_PATH}'")
+-            endif()
+-
+-            execute_process(COMMAND install_name_tool -change "${DEP}" "@rpath/${DEP_NAME}" "${ITEM_FULL_BUNDLE_PATH}")
+-
+-            set(DEP_FULL_BUNDLE_PATH "${BUNDLE_DIR}/${DEP_BUNDLE_PATH}")
+-            execute_process(COMMAND chmod u+w "${DEP_FULL_BUNDLE_PATH}")
+-            execute_process(COMMAND install_name_tool -id "@rpath/${DEP_NAME}" "${DEP_FULL_BUNDLE_PATH}")
+-
+-            list(REMOVE_ITEM BUNDLE_ITEMS "${DEP_BUNDLE_PATH}")
+-            list(APPEND BUNDLE_ITEMS "${DEP_BUNDLE_PATH}")
+-        endforeach()
+-    endwhile()
+ endfunction()
+ 
+ function(tr_glib_compile_resources TGT NAME INPUT_DIR INPUT_FILE OUTPUT_FILE_BASE)
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
new file mode 100644
index 000000000000..40b2bb89776a
--- /dev/null
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -0,0 +1,258 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  python3,
+  openssl,
+  curl,
+  libevent,
+  inotify-tools,
+  systemd,
+  zlib,
+  rapidjson,
+  small,
+  libb64,
+  libutp_3_4,
+  libdeflate,
+  utf8cpp,
+  fast-float,
+  fmt,
+  libpsl,
+  miniupnpc,
+  dht,
+  libnatpmp,
+  # Build options
+  enableGTK3 ? false,
+  gtkmm3,
+  libpthread-stubs,
+  wrapGAppsHook3,
+  enableQt5 ? false,
+  enableQt6 ? false,
+  enableMac ? false,
+  qt5,
+  qt6Packages,
+  nixosTests,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  enableDaemon ? true,
+  enableCli ? true,
+  installLib ? false,
+  apparmorRulesFromClosure,
+  ibtool,
+  actool,
+  coreutils,
+  makeWrapper,
+}:
+
+let
+  inherit (lib) cmakeBool optionals optionalString;
+
+  apparmorRules = apparmorRulesFromClosure { name = "transmission-daemon"; } (
+    [
+      curl
+      libdeflate
+      libevent
+      libnatpmp
+      libpsl
+      miniupnpc
+      openssl
+      zlib
+    ]
+    ++ optionals enableSystemd [ systemd ]
+    ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ]
+  );
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "transmission";
+  version = "4.1.1";
+
+  src = fetchFromGitHub {
+    owner = "transmission";
+    repo = "transmission";
+    tag = finalAttrs.version;
+    hash = "sha256-c3BOQ25xWIj4bLDQDnfzw9ZyuPemyHrK2Ua0jbOSuOw=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    ./0001-Skip-bundle-fixup.patch
+  ];
+
+  outputs = [
+    "out"
+  ]
+  ++ optionals stdenv.hostPlatform.isLinux [
+    "apparmor"
+  ];
+
+  # Remove once https://github.com/NixOS/nixpkgs/pull/508307 lands
+  # Stop clang trying to write in $HOME
+  env.CLANG_MODULE_CACHE_PATH = "/tmp/clang_module_cache";
+
+  cmakeFlags = [
+    (cmakeBool "ENABLE_CLI" enableCli)
+    (cmakeBool "ENABLE_DAEMON" enableDaemon)
+    (cmakeBool "ENABLE_GTK" enableGTK3)
+    (cmakeBool "ENABLE_MAC" enableMac)
+    (cmakeBool "ENABLE_QT" (enableQt5 || enableQt6))
+    (cmakeBool "INSTALL_LIB" installLib)
+    (cmakeBool "RUN_CLANG_TIDY" false)
+  ]
+  ++ optionals stdenv.hostPlatform.isDarwin [
+    # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
+    # we don't have a compatible-enough signing tool right now
+    "-DCODESIGN_EXECUTABLE=${lib.getExe' coreutils "true"}"
+    "-DACTOOL_EXECUTABLE=${lib.getExe actool}"
+  ];
+
+  postPatch = ''
+    # Clean third-party libraries to ensure system ones are used.
+    # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
+    pushd third-party
+    for f in *; do
+        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl|madler-crcany ]]; then
+            rm -r "$f"
+        fi
+    done
+    popd
+    rm \
+      cmake/FindFastFloat.cmake \
+      cmake/FindFmt.cmake \
+      cmake/FindRapidJSON.cmake \
+      cmake/FindSmall.cmake \
+      cmake/FindUtfCpp.cmake
+    # Upstream uses different config file name.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'find_package(UtfCpp)' 'find_package(utf8cpp)'
+  ''
+  + optionalString (stdenv.hostPlatform.isDarwin && (enableQt5 || enableQt6)) ''
+    substituteInPlace qt/CMakeLists.txt \
+      --replace-fail \
+        'transmission::qt_impl)' \
+        'transmission::qt_impl "-framework AppKit" "-framework CoreGraphics")'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    python3
+  ]
+  ++ optionals enableGTK3 [ wrapGAppsHook3 ]
+  ++ optionals enableQt5 [ qt5.wrapQtAppsHook ]
+  ++ optionals enableQt6 [ qt6Packages.wrapQtAppsHook ]
+  ++ optionals enableMac [
+    ibtool
+    actool
+    makeWrapper
+  ];
+
+  buildInputs = [
+    curl
+    dht
+    fast-float
+    fmt
+    libb64
+    libdeflate
+    libevent
+    libnatpmp
+    libpsl
+    libutp_3_4
+    miniupnpc
+    openssl
+    rapidjson
+    small
+    utf8cpp
+    zlib
+  ]
+  ++ optionals enableQt5 (
+    with qt5;
+    [
+      qttools
+      qtbase
+    ]
+  )
+  ++ optionals enableQt6 (
+    with qt6Packages;
+    [
+      qttools
+      qtbase
+      qtsvg
+    ]
+  )
+  ++ optionals enableGTK3 [
+    gtkmm3
+    libpthread-stubs
+  ]
+  ++ optionals enableSystemd [ systemd ]
+  ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ];
+
+  postInstall =
+    optionalString stdenv.hostPlatform.isLinux ''
+      mkdir $apparmor
+      cat >$apparmor/bin.transmission-daemon <<EOF
+      abi <abi/4.0>,
+      include <tunables/global>
+      profile $out/bin/transmission-daemon {
+        include <abstractions/base>
+        include <abstractions/nameservice>
+        include <abstractions/ssl_certs>
+        include "${apparmorRules}"
+        @{PROC}/sys/kernel/random/uuid r,
+        @{PROC}/sys/vm/overcommit_memory r,
+        @{PROC}/@{pid}/environ r,
+        @{PROC}/@{pid}/mounts r,
+        /tmp/tr_session_id_* rwk,
+
+        $out/share/transmission/public_html/** r,
+
+        include if exists <local/bin.transmission-daemon>
+      }
+      EOF
+      install -Dm0444 -t $out/share/icons ../icons/hicolor_apps_scalable_transmission.svg
+    ''
+    + optionalString enableMac ''
+      makeWrapper $out/Applications/Transmission.app/Contents/MacOS/Transmission $out/bin/transmission-mac
+    '';
+
+  passthru.tests = {
+    apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
+    smoke-test = nixosTests.bittorrent;
+  };
+
+  meta = {
+    description = "Fast, easy and free BitTorrent client";
+    mainProgram =
+      if (enableQt5 || enableQt6) then
+        "transmission-qt"
+      else if enableGTK3 then
+        "transmission-gtk"
+      else if enableMac then
+        "transmission-mac"
+      else
+        "transmission-cli";
+    longDescription = ''
+      Transmission is a BitTorrent client which features a simple interface
+      on top of a cross-platform back-end.
+      Feature spotlight:
+        * Uses fewer resources than other clients
+        * Native Mac, GTK and Qt GUI clients
+        * Daemon ideal for servers, embedded systems, and headless use
+        * All these can be remote controlled by Web and Terminal clients
+        * Bluetack (PeerGuardian) blocklists with automatic updates
+        * Full encryption, DHT, and PEX support
+    '';
+    homepage = "https://www.transmissionbt.com/";
+    maintainers = with lib.maintainers; [ nyanloutre ];
+    license = with lib.licenses; [
+      gpl2Plus
+      mit
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 461179a42573..36a3fd181cb3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2169,6 +2169,7 @@ mapAliases {
   transmission_3-gtk = throw "transmission_3-gtk has been removed in favour of transmission_4-gtk. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2025-10-26
   transmission_3-qt = throw "transmission_3-qt has been removed in favour of transmission_4-qt. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2025-10-26
   transmission_3_noSystemd = throw "transmission_3_noSystemd has been removed in favour of transmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2025-10-26
+  transmission_4-qt = transmission_4-qt5; # Added 2026-06-05
   travis = throw "'travis' has been removed because upstream has stopped maintaining it, and it contains dependencies with security vulnerabilities."; # Added 2026-02-14
   treefmt2 = throw "'treefmt2' has been renamed to/replaced by 'treefmt'"; # Converted to throw 2025-10-27
   tremor-language-server = throw "'tremor-language-server' has been removed because it is unmaintained"; # Added 2025-11-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c8357525f19..9c86d51e9eca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9936,20 +9936,6 @@ with pkgs;
 
   trustedqsl = tqsl; # Alias added 2019-02-10
 
-  transmission_4 = callPackage ../applications/networking/p2p/transmission/4.nix {
-    libutp = libutp_3_4;
-  };
-  libtransmission_4 = transmission_4.override {
-    installLib = true;
-    enableDaemon = false;
-    enableCli = false;
-  };
-  transmission_4-gtk = transmission_4.override { enableGTK3 = true; };
-  transmission_4-qt5 = transmission_4.override { enableQt5 = true; };
-  transmission_4-qt6 = transmission_4.override { enableQt6 = true; };
-  transmission_4-qt = transmission_4-qt5;
-  transmission_4-mac = transmission_4.override { enableMac = true; };
-
   tinywl = callPackage ../applications/window-managers/tinywl {
     wlroots = wlroots_0_20;
   };
