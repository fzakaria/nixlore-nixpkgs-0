From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cpprestsdk: init at 2.10.19
Date: Sun, 06 Dec 2026 11:21:56 +0000
Message-ID: <598283.patch.35952f7bdb67@nixpkgs.nixlore.dev>
In-Reply-To: <598283@nixpkgs.nixlore.dev>
References: <598283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598283/commits/35952f7bdb674f790aa11c311692092186f49ea2
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Orchestrator Neon)
---
 .../no-header-only-boost-components.patch     | 12 ++++
 pkgs/by-name/cp/cpprestsdk/package.nix        | 65 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpprestsdk/no-header-only-boost-components.patch
 create mode 100644 pkgs/by-name/cp/cpprestsdk/package.nix

diff --git a/pkgs/by-name/cp/cpprestsdk/no-header-only-boost-components.patch b/pkgs/by-name/cp/cpprestsdk/no-header-only-boost-components.patch
new file mode 100644
index 000000000000..96d3110992a6
--- /dev/null
+++ b/pkgs/by-name/cp/cpprestsdk/no-header-only-boost-components.patch
@@ -0,0 +1,12 @@
+diff --git a/Release/cmake/cpprest_find_boost.cmake b/Release/cmake/cpprest_find_boost.cmake
+--- a/Release/cmake/cpprest_find_boost.cmake
++++ b/Release/cmake/cpprest_find_boost.cmake
+@@ -46,7 +46,7 @@
+     endif()
+     cpprestsdk_find_boost_android_package(Boost ${BOOST_VERSION} EXACT REQUIRED COMPONENTS random system thread filesystem chrono atomic)
+   elseif(UNIX)
+-    find_package(Boost REQUIRED COMPONENTS random system thread filesystem chrono atomic date_time regex)
++    find_package(Boost REQUIRED COMPONENTS random thread filesystem chrono date_time regex)
+   else()
+     find_package(Boost REQUIRED COMPONENTS system date_time regex)
+   endif()
diff --git a/pkgs/by-name/cp/cpprestsdk/package.nix b/pkgs/by-name/cp/cpprestsdk/package.nix
new file mode 100644
index 000000000000..f868d561cc8c
--- /dev/null
+++ b/pkgs/by-name/cp/cpprestsdk/package.nix
@@ -0,0 +1,65 @@
+{
+  boost186,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  openssl,
+  stdenv,
+  websocketpp,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cpprestsdk";
+  version = "2.10.19";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "cpprestsdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zKam91x6wbG0vOxFXGQI/RKFf+fXGbn166YTjZUJ6yY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # boost_atomic and boost_system are header-only since boost 1.75/1.69
+    # and are no longer installed as CMake components by our boost, so they
+    # cannot be requested here.
+    ./no-header-only-boost-components.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    # cpprestsdk uses the boost::asio io_service API that boost 1.87 removed,
+    # and it is archived upstream, so build it against the last compatible
+    # boost.
+    boost186
+    openssl
+    websocketpp
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTS" false)
+    (lib.cmakeBool "BUILD_SAMPLES" false)
+    (lib.cmakeBool "WERROR" false)
+  ];
+
+  meta = {
+    description = "Asynchronous C++ library for cloud-based client-server communication";
+    longDescription = ''
+      The C++ REST SDK is a Microsoft project for cloud-based client-server
+      communication in native code using a modern asynchronous C++ API
+      design. It is in maintenance mode, but still widely used for HTTP(S)
+      and WebSocket clients and servers.
+    '';
+    homepage = "https://github.com/microsoft/cpprestsdk";
+    changelog = "https://github.com/microsoft/cpprestsdk/blob/v${finalAttrs.version}/changelog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = lib.platforms.unix;
+  };
+})
