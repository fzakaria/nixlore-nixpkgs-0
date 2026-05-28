From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero-{cli,gui}: 0.18.4.6 -> 0.18.5.0
Date: Thu, 28 May 2026 17:40:48 +0000
Message-ID: <525264.patch.f8bb4852b004@nixpkgs.nixlore.dev>
In-Reply-To: <525264@nixpkgs.nixlore.dev>
References: <525264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525264/commits/f8bb4852b00459d6a9e00c1937441294a95a050b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b447e25ce68c57da00cb144996142f18455efb3b)
---
 pkgs/by-name/mo/monero-cli/package.nix        |  6 +-
 .../mo/monero-cli/use-system-libraries.patch  | 76 +------------------
 pkgs/by-name/mo/monero-gui/package.nix        |  6 +-
 3 files changed, 8 insertions(+), 80 deletions(-)

diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
index a1a1d5645f2c..e53a3932694e 100644
--- a/pkgs/by-name/mo/monero-cli/package.nix
+++ b/pkgs/by-name/mo/monero-cli/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   boost186,
   libsodium,
-  miniupnpc,
   openssl,
   python3,
   randomx,
@@ -39,13 +38,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "monero-cli";
-  version = "0.18.4.6";
+  version = "0.18.5.0";
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero";
     rev = "v${version}";
-    hash = "sha256-A7EqamADbTyK6l26foSXfZLH94OUUMsgi7jdsKRubXU=";
+    hash = "sha256-clw+7mZenWp58iA7fuEp4BPFH3KUwL53cC4IChIVh7w=";
   };
 
   patches = [
@@ -69,7 +68,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boost186 # uses boost/asio/io_service.hpp
     libsodium
-    miniupnpc
     openssl
     randomx
     rapidjson
diff --git a/pkgs/by-name/mo/monero-cli/use-system-libraries.patch b/pkgs/by-name/mo/monero-cli/use-system-libraries.patch
index 33dc84018bcb..48755ca7c2d2 100644
--- a/pkgs/by-name/mo/monero-cli/use-system-libraries.patch
+++ b/pkgs/by-name/mo/monero-cli/use-system-libraries.patch
@@ -1,79 +1,11 @@
 diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index 538e4d215..cc4b0a346 100644
+index 5bdd5d9b4..3af6c5f5a 100644
 --- a/external/CMakeLists.txt
 +++ b/external/CMakeLists.txt
-@@ -35,26 +35,14 @@
- # ...except for FreeBSD, because FreeBSD is a special case that doesn't play well with
- # others.
- 
--find_package(Miniupnpc REQUIRED)
--
--message(STATUS "Using in-tree miniupnpc")
--set(UPNPC_NO_INSTALL TRUE CACHE BOOL "Disable miniupnp installation" FORCE)
--set(UPNPC_BUILD_SHARED OFF CACHE BOOL "Disable building shared library" FORCE)
--add_subdirectory(miniupnp/miniupnpc)
--set_property(TARGET libminiupnpc-static PROPERTY FOLDER "external")
--set_property(TARGET libminiupnpc-static PROPERTY POSITION_INDEPENDENT_CODE ON)
--if(MSVC)
--  set_property(TARGET libminiupnpc-static APPEND_STRING PROPERTY COMPILE_FLAGS " -wd4244 -wd4267")
--elseif(NOT MSVC)
--  set_property(TARGET libminiupnpc-static APPEND_STRING PROPERTY COMPILE_FLAGS " -Wno-undef -Wno-unused-result -Wno-unused-value")
--endif()
--if(CMAKE_SYSTEM_NAME MATCHES "NetBSD")
--	set_property(TARGET libminiupnpc-static APPEND_STRING PROPERTY COMPILE_FLAGS " -D_NETBSD_SOURCE")
--endif()
--
--set(UPNP_LIBRARIES "libminiupnpc-static" PARENT_SCOPE)
-+find_package(PkgConfig REQUIRED)
-+pkg_check_modules(MINIUPNPC REQUIRED miniupnpc)
-+link_libraries(${MINIUPNPC_LIBRARIES})
-+include_directories(${MINIUPNPC_INCLUDE_DIRS})
- 
-+find_package(RapidJSON)
- find_package(Unbound)
-+find_library(RANDOMX_LIBRARY randomx)
- 
- if(NOT UNBOUND_INCLUDE_DIR)
-   die("Could not find libunbound")
-@@ -70,4 +58,3 @@ endif()
+@@ -44,4 +44,5 @@ endif()
  add_subdirectory(db_drivers)
  add_subdirectory(easylogging++)
  add_subdirectory(qrcodegen)
 -add_subdirectory(randomx EXCLUDE_FROM_ALL)
-diff --git a/src/p2p/net_node.inl b/src/p2p/net_node.inl
-index 884a7b5fc..24c10334e 100644
---- a/src/p2p/net_node.inl
-+++ b/src/p2p/net_node.inl
-@@ -60,9 +60,9 @@
- #include "cryptonote_core/cryptonote_core.h"
- #include "net/parse.h"
- 
--#include <miniupnp/miniupnpc/miniupnpc.h>
--#include <miniupnp/miniupnpc/upnpcommands.h>
--#include <miniupnp/miniupnpc/upnperrors.h>
-+#include <miniupnpc/miniupnpc.h>
-+#include <miniupnpc/upnpcommands.h>
-+#include <miniupnpc/upnperrors.h>
- 
- #undef MONERO_DEFAULT_LOG_CATEGORY
- #define MONERO_DEFAULT_LOG_CATEGORY "net.p2p"
-@@ -2989,7 +2989,8 @@ namespace nodetool
-     UPNPUrls urls;
-     IGDdatas igdData;
-     char lanAddress[64];
--    result = UPNP_GetValidIGD(deviceList, &urls, &igdData, lanAddress, sizeof lanAddress);
-+    char wanAddress[64];
-+    result = UPNP_GetValidIGD(deviceList, &urls, &igdData, lanAddress, sizeof lanAddress, wanAddress, sizeof wanAddress);
-     freeUPNPDevlist(deviceList);
-     if (result > 0) {
-       if (result == 1) {
-@@ -3057,7 +3058,8 @@ namespace nodetool
-     UPNPUrls urls;
-     IGDdatas igdData;
-     char lanAddress[64];
--    result = UPNP_GetValidIGD(deviceList, &urls, &igdData, lanAddress, sizeof lanAddress);
-+    char wanAddress[64];
-+    result = UPNP_GetValidIGD(deviceList, &urls, &igdData, lanAddress, sizeof lanAddress, wanAddress, sizeof wanAddress);
-     freeUPNPDevlist(deviceList);
-     if (result > 0) {
-       if (result == 1) {
++find_library(RANDOMX_LIBRARY randomx)
++find_package(RapidJSON)
diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index 824c0505a49e..6b5d85f65dde 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -7,7 +7,6 @@
   libgcrypt,
   libgpg-error,
   libsodium,
-  miniupnpc,
   monero-cli,
   pkg-config,
   qt5,
@@ -28,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "monero-gui";
-  version = "0.18.4.7";
+  version = "0.18.5.0";
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero-gui";
     rev = "v${version}";
-    hash = "sha256-22v4KwtmjIkeQXfMdxCQr6TUdAEih6xwtNPbuzpQDZk=";
+    hash = "sha256-uBZMBQ6Co1+H8DsyeL1vbjtVlKyIkJopKxHxr24BZv0=";
   };
 
   nativeBuildInputs = [
@@ -49,7 +48,6 @@ stdenv.mkDerivation rec {
     libgcrypt
     libgpg-error
     libsodium
-    miniupnpc
     qt5.qtbase
     qt5.qtdeclarative
     qt5.qtgraphicaleffects
