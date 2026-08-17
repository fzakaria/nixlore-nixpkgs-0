From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bb-launcher: init at 16.12
Date: Mon, 17 Aug 2026 09:20:19 +0000
Message-ID: <553579.patch.b22737e110e8@nixpkgs.nixlore.dev>
In-Reply-To: <553579@nixpkgs.nixlore.dev>
References: <553579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553579/commits/b22737e110e8aa4960a606bc5aeca331c6d471c4
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bb-launcher/package.nix       | 132 ++++++++++++++++++
 .../bb/bb-launcher/unbundle-externals.patch   | 103 ++++++++++++++
 .../bb/bb-launcher/use-nix-shadps4.patch      |  16 +++
 3 files changed, 251 insertions(+)
 create mode 100644 pkgs/by-name/bb/bb-launcher/package.nix
 create mode 100644 pkgs/by-name/bb/bb-launcher/unbundle-externals.patch
 create mode 100644 pkgs/by-name/bb/bb-launcher/use-nix-shadps4.patch

diff --git a/pkgs/by-name/bb/bb-launcher/package.nix b/pkgs/by-name/bb/bb-launcher/package.nix
new file mode 100644
index 000000000000..9d15c4961045
--- /dev/null
+++ b/pkgs/by-name/bb/bb-launcher/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  qt6,
+  cryptopp,
+  fmt,
+  libarchive,
+  nlohmann_json,
+  pugixml,
+  sdl3,
+  toml11,
+  vulkan-headers,
+  vulkan-loader,
+  vulkan-volk,
+  zarchive,
+  zstd,
+  nix-update-script,
+  shadps4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bb-launcher";
+  version = "16.12";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "rainmakerv3";
+    repo = "BB_Launcher";
+    tag = "Release${finalAttrs.version}";
+    hash = "sha256-W6La/VGcssN1vLKSGYGydaUXkYJjzqj+CKqWituO4GU=";
+
+    # qmicroz is the only external left after unbundle-externals.patch, and
+    # qtstatic is a big prebuilt Qt for Windows only, so free some disk space.
+    postCheckout = ''
+      git -C "$out/externals" submodule update --init microz
+      rm -r "$out/qtstatic" "$out/WebView2SDK"
+    '';
+  };
+
+  patches = [
+    # Devendor various vendored dependencies in favor of linking against nixpkgs' versions.
+    # Only qmicroz and the miniz it carries stay vendored, being unpackaged.
+    # Of the forked pins there (fmt, sdl3, cryptopp) only cryptopp diverges, in
+    # clang-cl branches inactive here.
+    # Recheck if any divergence was added when updating.
+    ./unbundle-externals.patch
+  ]
+  # BB_Launcher otherwise only runs builds the user picks in its file dialog or
+  # downloads through it, and those downloads are dynamically linked binaries.
+  # Selecting a /nix/store path by hand would go stale quickly.
+  # This patch injects ${shadps4} if the set one either doesn't exist, or is a
+  # /nix/store path (which may be stale by now).
+  # If a user doesn't want that, they can simply do `bb-launcher.override { shadps4 = null; }`
+  ++ lib.optional (shadps4 != null) ./use-nix-shadps4.patch;
+
+  postPatch = lib.optionalString (shadps4 != null) ''
+    substituteInPlace settings/config.cpp \
+      --subst-var-by shadps4 ${lib.getExe shadps4} \
+      --subst-var-by storeDir ${builtins.storeDir}
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+    qt6.qttools
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtwebsockets
+    qt6.qtwebview
+    qt6.qtwebengine
+    qt6.qtwebchannel
+    cryptopp
+    fmt
+    libarchive
+    nlohmann_json
+    pugixml
+    sdl3
+    toml11
+    vulkan-headers
+    vulkan-volk
+    zarchive
+    zstd
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_WEBENGINE" true)
+  ];
+
+  # volk dlopens the loader at runtime
+  qtWrapperArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ vulkan-loader ])
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "Release(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Dedicated shadPS4 launcher focused entirely on Bloodborne";
+    longDescription = ''
+      BB_Launcher is a dedicated shadPS4 launcher focused entirely on
+      Bloodborne, with mod management, save/trophy management and a shadPS4
+      settings editor.
+
+      It runs the packaged shadPS4 by default. Override `shadps4` to run a
+      different build, or set `shadps4 = null` to manage builds entirely from
+      within the app.
+    '';
+    homepage = "https://github.com/rainmakerv3/BB_Launcher";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kilyanni ];
+    mainProgram = "BB_Launcher";
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/bb/bb-launcher/unbundle-externals.patch b/pkgs/by-name/bb/bb-launcher/unbundle-externals.patch
new file mode 100644
index 000000000000..adbf1ccd3857
--- /dev/null
+++ b/pkgs/by-name/bb/bb-launcher/unbundle-externals.patch
@@ -0,0 +1,103 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 11aba11..be7d500 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -106,6 +106,9 @@ find_package(pugixml 1.14 CONFIG)
+ find_package(fmt 10.2.0 CONFIG)
+ find_package(SDL3 3.1.2 CONFIG)
+ find_package(VulkanHeaders 1.4.324 CONFIG)
++find_package(nlohmann_json 3.11.0 CONFIG)
++find_package(volk 1.3.270 CONFIG)
++find_package(LibArchive 3.6.0)
+ if (APPLE)
+     find_package(date 3.0.1 CONFIG)
+ endif()
+@@ -284,8 +287,8 @@ target_include_directories(BB_Launcher PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
+ target_include_directories(BB_Launcher PRIVATE externals/microz/miniz)
+ 
+ target_link_libraries(BB_Launcher PRIVATE Qt6::Widgets Qt6::Network Qt6::Quick Qt6::QuickWidgets Qt6::WebView Qt6::WebSockets Qt6::Concurrent)
+-target_link_libraries(BB_Launcher PRIVATE fmt::fmt toml11::toml11 nlohmann_json::nlohmann_json pugixml::pugixml SDL3::SDL3 Vulkan::Headers volk_headers ZArchive::zarchive)
+-target_link_libraries(BB_Launcher PRIVATE qmicroz cryptopp::cryptopp liblzma archive_static)
++target_link_libraries(BB_Launcher PRIVATE fmt::fmt toml11::toml11 nlohmann_json::nlohmann_json pugixml::pugixml SDL3::SDL3 Vulkan::Headers volk::volk_headers ZArchive::zarchive)
++target_link_libraries(BB_Launcher PRIVATE qmicroz cryptopp::cryptopp LibArchive::LibArchive)
+ 
+ if (CMAKE_SYSTEM_NAME STREQUAL "Linux" AND USE_WEBENGINE)
+     target_link_libraries(BB_Launcher PRIVATE Qt6::WebEngineCore Qt6::WebEngineWidgets Qt6::WebChannel)
+diff --git a/externals/CMakeLists.txt b/externals/CMakeLists.txt
+index 2b2a8d0..0581b5a 100644
+--- a/externals/CMakeLists.txt
++++ b/externals/CMakeLists.txt
+@@ -41,17 +41,17 @@ endif()
+ # microz
+ add_subdirectory(microz)
+ 
+-# zlib from qmicroz
+-add_library(miniz_zlib STATIC microz/miniz/miniz.c)
+-target_compile_definitions(miniz_zlib PUBLIC MINIZ_NO_ZLIB_NAMESPACES)
+-add_library(ZLIB::ZLIB ALIAS miniz_zlib)
+-
+ #nlohmann json 
+-set(JSON_BuildTests OFF CACHE INTERNAL "")
+-add_subdirectory(json)
++if (NOT TARGET nlohmann_json::nlohmann_json)
++    set(JSON_BuildTests OFF CACHE INTERNAL "")
++    add_subdirectory(json)
++endif()
+ 
+ #volk
+-add_subdirectory(volk)
++if (NOT TARGET volk::volk_headers)
++    add_subdirectory(volk)
++    add_library(volk::volk_headers ALIAS volk_headers)
++endif()
+ 
+ # vulkan-headers
+ if (NOT TARGET Vulkan::Headers)
+@@ -77,6 +77,13 @@ if (NOT TARGET cryptopp::cryptopp)
+     endif()
+ endif()
+ 
++if (NOT TARGET LibArchive::LibArchive)
++
++# zlib from qmicroz
++add_library(miniz_zlib STATIC microz/miniz/miniz.c)
++target_compile_definitions(miniz_zlib PUBLIC MINIZ_NO_ZLIB_NAMESPACES)
++add_library(ZLIB::ZLIB ALIAS miniz_zlib)
++
+ # liblzma
+ set(ENABLE_NLS OFF CACHE BOOL "Disable NLS" FORCE)
+ add_subdirectory(xz)
+@@ -109,6 +116,24 @@ if (WIN32 AND CMAKE_BUILD_TYPE STREQUAL "Debug")
+     set(HAVE_WCSCPY 1 CACHE INTERNAL "Define to 1 if you have the wcscpy function" FORCE)
+ endif()
+ add_subdirectory(libarchive)
++add_library(LibArchive::LibArchive ALIAS archive_static)
++
++endif()
++
++# ZArchive ships no CMake config, only a pkg-config file.
++if (NOT TARGET zarchive)
++    find_package(PkgConfig QUIET)
++    if (PkgConfig_FOUND)
++        pkg_check_modules(zarchive IMPORTED_TARGET GLOBAL zarchive)
++        pkg_check_modules(libzstd IMPORTED_TARGET GLOBAL libzstd)
++    endif()
++endif()
++
++if (TARGET PkgConfig::zarchive)
++    set_property(TARGET PkgConfig::zarchive APPEND PROPERTY
++        INTERFACE_LINK_LIBRARIES PkgConfig::libzstd)
++    add_library(ZArchive::zarchive ALIAS PkgConfig::zarchive)
++else()
+ 
+ # zstd (dependency of ZArchive)
+ if (NOT TARGET libzstd_static)
+@@ -135,6 +160,8 @@ if (NOT TARGET zarchive)
+     add_library(ZArchive::zarchive ALIAS zarchive)
+ endif()
+ 
++endif()
++
+ if (APPLE)
+      # date
+     if (NOT TARGET date::date-tz)
diff --git a/pkgs/by-name/bb/bb-launcher/use-nix-shadps4.patch b/pkgs/by-name/bb/bb-launcher/use-nix-shadps4.patch
new file mode 100644
index 000000000000..7fcd27771fb4
--- /dev/null
+++ b/pkgs/by-name/bb/bb-launcher/use-nix-shadps4.patch
@@ -0,0 +1,16 @@
+diff --git a/settings/config.cpp b/settings/config.cpp
+index 3079300..8cdb50f 100644
+--- a/settings/config.cpp
++++ b/settings/config.cpp
+@@ -103,6 +103,11 @@ void LoadSettings() {
+         CustomUserFolder = toml::find_fs_path_or(launcher, "CustomUserFolder", {});
+     }
+ 
++    if (Common::shadPs4Executable.string().starts_with("@storeDir@/") ||
++        !std::filesystem::exists(Common::shadPs4Executable)) {
++        Common::shadPs4Executable = "@shadps4@";
++    }
++
+     if (std::filesystem::exists(Common::installPath)) {
+         Common::game_serial = Common::GetGameSerial(Common::installPath);
+     } else {
