From: "Mysaa Java" <mysaa@hadoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] APCpp: init at 0-unstable-2026-08-25
Date: Mon, 24 Aug 2026 14:01:16 +0000
Message-ID: <556081.patch.384c0cdf1093@nixpkgs.nixlore.dev>
In-Reply-To: <556081@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081/commits/384c0cdf10937d30c137829c7813621e2593aabd
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apcpp/package.nix             | 48 +++++++++++++++++++
 .../ap/apcpp/use-system-ixwebsocket.patch     | 24 ++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ap/apcpp/package.nix
 create mode 100644 pkgs/by-name/ap/apcpp/use-system-ixwebsocket.patch

diff --git a/pkgs/by-name/ap/apcpp/package.nix b/pkgs/by-name/ap/apcpp/package.nix
new file mode 100644
index 000000000000..487c25adaaf9
--- /dev/null
+++ b/pkgs/by-name/ap/apcpp/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  ixwebsocket,
+  openssl,
+  cmake,
+  jsoncpp,
+  zlib,
+}:
+stdenv.mkDerivation {
+  pname = "apcpp";
+  version = "0-unstable-2026-08-25";
+
+  src = fetchFromGitHub {
+    owner = "N00byKing";
+    repo = "APCpp";
+    rev = "172f683d4306b4fa209949419993198f87d881ed";
+    hash = "sha256-kcVZQlKl6DVWKkOxnduv+XezISYP1q8YKkClS/rmn1M=";
+  };
+
+  patches = [
+    ./use-system-ixwebsocket.patch
+  ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    ixwebsocket
+    zlib
+    jsoncpp
+    openssl
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/N00byKing/APCpp";
+    description = "C++ Library for Clients interfacing with the Archipelago Multi-Game Randomizer";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ mysaa ];
+  };
+}
diff --git a/pkgs/by-name/ap/apcpp/use-system-ixwebsocket.patch b/pkgs/by-name/ap/apcpp/use-system-ixwebsocket.patch
new file mode 100644
index 000000000000..f36d860673b0
--- /dev/null
+++ b/pkgs/by-name/ap/apcpp/use-system-ixwebsocket.patch
@@ -0,0 +1,24 @@
+--- x/CMakeLists.txt	2026-08-14 01:11:31.296420655 +0200
++++ y/CMakeLists.txt	2026-08-20 17:43:39.082357025 +0200
+@@ -63,10 +63,17 @@
+     add_library(ZLIB::ZLIB ALIAS zlibstatic)
+ endif (MINGW OR NOT ZLIB_FOUND)
+ 
+-set(IXWEBSOCKET_INSTALL OFF CACHE BOOL "" FORCE)
+-add_subdirectory(IXWebSocket)
+-include_directories(IXWebSocket)
+-target_link_libraries(APCpp ixwebsocket)
++# Attempt finding system version of IxWebSocket
++find_package(PkgConfig)
++if (PKGCONFIG_FOUND AND (NOT MINGW))
++    pkg_check_modules(IXWEBSOCKET ixwebsocket)
++    if (IXWEBSOCKET_FOUND)
++        include_directories(${IXWEBSOCKET_INCLUDE_DIRS})
++        target_link_libraries(APCpp ${IXWEBSOCKET_LDFLAGS})
++    endif(IXWEBSOCKET_FOUND)
++endif(PKGCONFIG_FOUND AND (NOT MINGW))
++
++target_link_libraries(APCpp)
+ 
+ if (MINGW)
+     target_link_libraries(APCpp -static -static-libstdc++ -static-libgcc)
