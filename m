From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apcpp: init at 0-unstable-2026-08-25
Date: Sun, 30 Aug 2026 00:17:56 +0000
Message-ID: <557853.patch.deacb4f57a3b@nixpkgs.nixlore.dev>
In-Reply-To: <557853@nixpkgs.nixlore.dev>
References: <557853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557853/commits/deacb4f57a3b5d148236e52649cd9041e25f5fe2
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apcpp/package.nix             | 48 +++++++++++++++++++
 ...prefer-system-version-of-ixwebsocket.patch | 38 +++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/ap/apcpp/package.nix
 create mode 100644 pkgs/by-name/ap/apcpp/prefer-system-version-of-ixwebsocket.patch

diff --git a/pkgs/by-name/ap/apcpp/package.nix b/pkgs/by-name/ap/apcpp/package.nix
new file mode 100644
index 000000000000..0e2df34c701c
--- /dev/null
+++ b/pkgs/by-name/ap/apcpp/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ixwebsocket,
+  jsoncpp,
+  openssl,
+  zlib,
+}:
+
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
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    ixwebsocket
+    jsoncpp
+    openssl
+    zlib
+  ];
+
+  patches = [ ./prefer-system-version-of-ixwebsocket.patch ];
+
+  meta = {
+    description = "C++ Library for Clients interfacing with the Archipelago Multi-Game Randomizer";
+    homepage = "https://github.com/N00byKing/APCpp";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/by-name/ap/apcpp/prefer-system-version-of-ixwebsocket.patch b/pkgs/by-name/ap/apcpp/prefer-system-version-of-ixwebsocket.patch
new file mode 100644
index 000000000000..2cf726eed478
--- /dev/null
+++ b/pkgs/by-name/ap/apcpp/prefer-system-version-of-ixwebsocket.patch
@@ -0,0 +1,38 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index d9ba2f0..a353d60 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -67,15 +67,28 @@ if (MINGW OR NOT ZLIB_FOUND)
+     add_library(ZLIB::ZLIB ALIAS zlibstatic)
+ endif (MINGW OR NOT ZLIB_FOUND)
+ 
+-set(IXWEBSOCKET_INSTALL OFF CACHE BOOL "" FORCE)
+-add_subdirectory(IXWebSocket)
+-include_directories(IXWebSocket)
+-target_link_libraries(APCpp ixwebsocket)
+-
+ if (MINGW)
+     target_link_libraries(APCpp -static -static-libstdc++ -static-libgcc)
+ endif(MINGW)
+ 
++# Attempt finding system version of IXWebSocket
++find_package(PkgConfig)
++if (PKGCONFIG_FOUND AND (NOT MINGW) AND (NOT BUNDLED_IXWEBSOCKET))
++    pkg_check_modules(IXWEBSOCKET ixwebsocket)
++    if (IXWEBSOCKET_FOUND)
++        include_directories(${IXWEBSOCKET_INCLUDE_DIRS})
++        target_link_libraries(APCpp ${IXWEBSOCKET_LDFLAGS})
++    endif(IXWEBSOCKET_FOUND)
++endif(PKGCONFIG_FOUND AND (NOT MINGW) AND (NOT BUNDLED_IXWEBSOCKET))
++
++# No system version: Enable bundled
++if((NOT IXWEBSOCKET_FOUND) OR BUNDLED_IXWEBSOCKET)
++    set(IXWEBSOCKET_INSTALL OFF CACHE BOOL "" FORCE)
++    add_subdirectory(IXWebSocket)
++    include_directories(ixwebsocket/include)
++    target_link_libraries(APCpp ixwebsocket_static)
++endif((NOT IXWEBSOCKET_FOUND) OR BUNDLED_IXWEBSOCKET)
++
+ # Attempt finding system version of JsonCpp
+ find_package(PkgConfig)
+ if (PKGCONFIG_FOUND AND (NOT MINGW) AND (NOT BUNDLED_JSONCPP))
