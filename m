From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lemonade-ai: init at 10.8.1
Date: Mon, 09 Mar 2026 19:14:59 +0000
Message-ID: <498314.patch.935a9f7c319c@nixpkgs.nixlore.dev>
In-Reply-To: <498314@nixpkgs.nixlore.dev>
References: <498314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498314/commits/935a9f7c319c0b0b402d9923fc2e955aa7b41061
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lemonade-sdk/lemonade/releases/tag/v10.8.1
---
 .../le/lemonade-ai/cmake_no_write.patch       |  17 ++
 pkgs/by-name/le/lemonade-ai/package.nix       | 181 ++++++++++++++++++
 2 files changed, 198 insertions(+)
 create mode 100644 pkgs/by-name/le/lemonade-ai/cmake_no_write.patch
 create mode 100644 pkgs/by-name/le/lemonade-ai/package.nix

diff --git a/pkgs/by-name/le/lemonade-ai/cmake_no_write.patch b/pkgs/by-name/le/lemonade-ai/cmake_no_write.patch
new file mode 100644
index 000000000000..2e2cd39e0766
--- /dev/null
+++ b/pkgs/by-name/le/lemonade-ai/cmake_no_write.patch
@@ -0,0 +1,17 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 70c3bf35..dcf56843 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -374,10 +374,10 @@ if(NOT USE_SYSTEM_LWS)
+     # Patch the CMakeLists.txt files to remove -Werror
+     file(READ "${libwebsockets_SOURCE_DIR}/CMakeLists.txt" LWS_CMAKE_MAIN)
+     string(REPLACE "-Werror" "" LWS_CMAKE_MAIN "${LWS_CMAKE_MAIN}")
+-    file(WRITE "${libwebsockets_SOURCE_DIR}/CMakeLists.txt" "${LWS_CMAKE_MAIN}")
++    # file(WRITE "${libwebsockets_SOURCE_DIR}/CMakeLists.txt" "${LWS_CMAKE_MAIN}")
+     file(READ "${libwebsockets_SOURCE_DIR}/lib/CMakeLists.txt" LWS_CMAKE_LIB)
+     string(REPLACE "-Werror" "" LWS_CMAKE_LIB "${LWS_CMAKE_LIB}")
+-    file(WRITE "${libwebsockets_SOURCE_DIR}/lib/CMakeLists.txt" "${LWS_CMAKE_LIB}")
++    # file(WRITE "${libwebsockets_SOURCE_DIR}/lib/CMakeLists.txt" "${LWS_CMAKE_LIB}")
+     # Now add the subdirectory
+     add_subdirectory(${libwebsockets_SOURCE_DIR} ${libwebsockets_BINARY_DIR})
+     message(STATUS "libwebsockets will be fetched (v${MIN_LWS_VERSION})")
diff --git a/pkgs/by-name/le/lemonade-ai/package.nix b/pkgs/by-name/le/lemonade-ai/package.nix
new file mode 100644
index 000000000000..4c31d8797961
--- /dev/null
+++ b/pkgs/by-name/le/lemonade-ai/package.nix
@@ -0,0 +1,181 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  libdrm,
+  pkg-config,
+  curl,
+  nlohmann_json,
+  openssl,
+  zstd,
+  cli11,
+  buildNpmPackage,
+  libnotify,
+  libappindicator-gtk3,
+  nix-update-script,
+  libsysprof-capture,
+  pcre2,
+  libdeflate,
+  lerc,
+  xz,
+  libwebp,
+  util-linux,
+  python314,
+  mbedtls,
+  libselinux,
+  libsepol,
+  libthai,
+  libdatrie,
+  libxdmcp,
+  libxkbcommon,
+  libepoxy,
+  systemd,
+  libxtst,
+}:
+let
+  version = "10.8.1";
+
+  src = fetchFromGitHub {
+    owner = "lemonade-sdk";
+    repo = "lemonade";
+    rev = "v${version}";
+    hash = "sha256-gmYvjvz0ZBHexqLUrfwpIJxl5OCroF61/9wdCB9aBik=";
+  };
+
+  httplib-src = fetchFromGitHub {
+    owner = "yhirose";
+    repo = "cpp-httplib";
+    rev = "v0.26.0";
+    hash = "sha256-+VPebnFMGNyChM20q4Z+kVOyI/qDLQjRsaGS0vo8kDM=";
+  };
+
+  httplib-local = stdenv.mkDerivation {
+    pname = "cpp-httplib";
+    version = "0.26.0";
+    src = httplib-src;
+    nativeBuildInputs = [ cmake ];
+  };
+
+  lws-src = fetchFromGitHub {
+    owner = "warmcat";
+    repo = "libwebsockets";
+    rev = "v4.5.8";
+    hash = "sha256-0pLBxOSKaxboHd9L27RKKqSJ9lVH4wPgKSyXEoJMal4=";
+  };
+
+  web-app = buildNpmPackage {
+    pname = "web-app";
+    inherit version src;
+    sourceRoot = "${src.name}/src/web-app";
+
+    npmDepsHash = "sha256-PqcaNNEt+V318GKhS6UIHaRF8DHPfM46RgVvAi4HaDU=";
+    postInstall = ''
+      mkdir $out/resources
+      cp -r dist/renderer/ $out/resources/web-app/
+    '';
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lemonade-ai";
+  inherit version src;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python314
+  ];
+
+  buildInputs = [
+    curl
+    nlohmann_json
+    openssl
+    zstd
+    cli11
+    libdrm
+    libnotify
+    libappindicator-gtk3
+    libsysprof-capture
+    pcre2
+    libdeflate
+    lerc
+    xz # lzma
+    mbedtls
+    libwebp
+    util-linux
+    libselinux
+    libsepol
+    libthai
+    libdatrie
+    libxdmcp
+    libxkbcommon
+    libepoxy
+    systemd
+    libxtst
+  ];
+
+  patches = [
+    ./cmake_no_write.patch
+  ];
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_JSON=ON"
+    "-DUSE_SYSTEM_CLI11=ON"
+    "-DUSE_SYSTEM_CURL=ON"
+    "-DUSE_SYSTEM_ZSTD=ON"
+    "-DUSE_SYSTEM_HTTPLIB=OFF"
+    "-DFETCHCONTENT_SOURCE_DIR_HTTPLIB=${httplib-src}"
+    "-DFETCHCONTENT_SOURCE_DIR_LIBWEBSOCKETS=${lws-src}"
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+  ];
+
+  env = {
+    NIX_LDFLAGS = "-lssl -lcrypto";
+  };
+
+  postPatch = ''
+    # Prevent CMake from trying to create symlinks in /usr/bin and /usr/lib
+    substituteInPlace src/cpp/tray/CMakeLists.txt \
+      --replace-warn 'if(NOT CMAKE_INSTALL_PREFIX STREQUAL "/usr")' 'if(FALSE)' \
+      --replace-warn 'if(UNIX AND NOT APPLE AND NOT CMAKE_INSTALL_PREFIX STREQUAL "/usr")' 'if(FALSE)'
+
+    substituteInPlace src/cpp/cli/CMakeLists.txt \
+      --replace-warn 'if(UNIX AND NOT APPLE AND NOT CMAKE_INSTALL_PREFIX STREQUAL "/usr")' 'if(FALSE)'
+
+    substituteInPlace CMakeLists.txt \
+      --replace-warn 'if(NOT CMAKE_INSTALL_PREFIX STREQUAL "/usr")' 'if(FALSE)'
+
+    # Prevent CMake from touching /etc
+    substituteInPlace CMakeLists.txt \
+      --replace-warn 'DESTINATION /etc/lemonade' 'DESTINATION ''${CMAKE_INSTALL_PREFIX}/etc/lemonade'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin/resources/web-app
+    cp -r $src/src/cpp/resources/* $out/bin/resources
+    chmod -R +w $out/bin/resources/
+    cp -r ${web-app}/resources/web-app/* $out/bin/resources/web-app/
+  '';
+
+  preFixup = ''
+    substituteInPlace $out/lib/pkgconfig/libwebsockets_static.pc --replace-fail "//" "/"
+    substituteInPlace $out/lib/pkgconfig/libwebsockets.pc --replace-fail "//" "/"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lemonade helps users discover and run local AI apps by serving optimized LLMs right from their own GPUs and NPUs";
+    homepage = "https://github.com/lemonade-sdk/lemonade/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ videl ];
+    mainProgram = "lemonade-server";
+    platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
