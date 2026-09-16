From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] amnezia-vpn: 5.0.0.5 -> 5.0.1.5
Date: Wed, 16 Sep 2026 23:00:35 +0000
Message-ID: <564045.patch.05d13e96277a@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/05d13e96277afce737c6cbde9831ceba50fcf7ea
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-conan-runtime-bundling.patch      | 65 ++++++++++++++++++-
 pkgs/by-name/am/amnezia-vpn/package.nix       |  8 +--
 pkgs/by-name/am/amnezia-vpn/xray-lib.nix      |  6 +-
 3 files changed, 70 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/am/amnezia-vpn/disable-conan-runtime-bundling.patch b/pkgs/by-name/am/amnezia-vpn/disable-conan-runtime-bundling.patch
index f2643e60e275..d2d7bca6195f 100644
--- a/pkgs/by-name/am/amnezia-vpn/disable-conan-runtime-bundling.patch
+++ b/pkgs/by-name/am/amnezia-vpn/disable-conan-runtime-bundling.patch
@@ -1,6 +1,8 @@
+diff --git a/service/server/CMakeLists.txt b/service/server/CMakeLists.txt
+index 4cc47168..b7840b4d 100644
 --- a/service/server/CMakeLists.txt
 +++ b/service/server/CMakeLists.txt
-@@ -341,56 +341,6 @@
+@@ -341,115 +341,6 @@ if(APPLE)
      )
  endif()
  
@@ -32,6 +34,30 @@
 -        ${CONAN_EXECS} ${CONAN_BINS}
 -        "$<TARGET_FILE_DIR:${PROJECT}>"
 -)
+-
+-# prebuilt openvpn carries the rpath of whatever machine baked it; point the
+-# build-tree copy at the local conan openssl (install rewrites it to $ORIGIN)
+-if(LINUX)
+-    file(GENERATE OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/set_openvpn_rpath.cmake
+-        CONTENT "file(RPATH_SET FILE \"$<TARGET_FILE_DIR:${PROJECT}>/openvpn\" NEW_RPATH \"$<TARGET_FILE_DIR:OpenSSL::SSL>\")\n"
+-    )
+-    add_custom_command(TARGET ${PROJECT} POST_BUILD
+-        COMMAND ${CMAKE_COMMAND} -P ${CMAKE_CURRENT_BINARY_DIR}/set_openvpn_rpath.cmake
+-    )
+-elseif(APPLE)
+-    file(GENERATE OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/set_openvpn_rpath.cmake CONTENT
+-[=[
+-set(ovpn "$<TARGET_FILE_DIR:AmneziaVPN-service>/openvpn")
+-set(dir "$<TARGET_FILE_DIR:OpenSSL::SSL>")
+-execute_process(COMMAND install_name_tool -delete_rpath "${dir}" "${ovpn}" ERROR_QUIET)
+-execute_process(COMMAND install_name_tool -add_rpath "${dir}" "${ovpn}")
+-]=]
+-    )
+-    add_custom_command(TARGET ${PROJECT} POST_BUILD
+-        COMMAND ${CMAKE_COMMAND} -P ${CMAKE_CURRENT_BINARY_DIR}/set_openvpn_rpath.cmake
+-    )
+-endif()
+-
 -if(WIN32)
 -    # using PERMISSIONS on Windows appends read-only flag
 -    # to the files so just omit it for it
@@ -40,7 +66,11 @@
 -        COMPONENT AmneziaVPN
 -    )
 -else()
--    install(FILES ${CONAN_EXECS}
+-    set(CONAN_EXECS_INSTALL ${CONAN_EXECS})
+-    if(LINUX)
+-        list(REMOVE_ITEM CONAN_EXECS_INSTALL "$<TARGET_FILE:openvpn::openvpn>")
+-    endif()
+-    install(FILES ${CONAN_EXECS_INSTALL}
 -        DESTINATION ${CMAKE_INSTALL_BINDIR}
 -        COMPONENT AmneziaVPN
 -        PERMISSIONS
@@ -53,6 +83,37 @@
 -    DESTINATION ${CMAKE_INSTALL_BINDIR}
 -    COMPONENT AmneziaVPN
 -)
+-
+-# install openvpn via the service's dep set to ship its openssl, then
+-# rewrite conan's absolute build rpath to a relative one for the package
+-if(LINUX)
+-    install(IMPORTED_RUNTIME_ARTIFACTS openvpn::openvpn
+-        RUNTIME_DEPENDENCY_SET service_deps
+-        PERMISSIONS
+-            OWNER_READ OWNER_EXECUTE
+-            GROUP_READ GROUP_EXECUTE
+-            WORLD_READ WORLD_EXECUTE
+-        COMPONENT AmneziaVPN
+-    )
+-    install(CODE "
+-        set(_ovpn \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_BINDIR}/openvpn\")
+-        file(CHMOD \"\${_ovpn}\" PERMISSIONS
+-            OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+-        file(RPATH_SET FILE \"\${_ovpn}\" NEW_RPATH \"$ORIGIN:$ORIGIN/../lib\")
+-        file(CHMOD \"\${_ovpn}\" PERMISSIONS
+-            OWNER_READ OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+-    "
+-        COMPONENT AmneziaVPN
+-    )
+-elseif(APPLE)
+-    install(CODE "
+-        set(_ovpn \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_BINDIR}/openvpn\")
+-        execute_process(COMMAND install_name_tool -delete_rpath \"$<TARGET_FILE_DIR:OpenSSL::SSL>\" \"\${_ovpn}\" ERROR_QUIET)
+-        execute_process(COMMAND install_name_tool -add_rpath \"@executable_path/../Frameworks\" \"\${_ovpn}\")
+-    "
+-        COMPONENT AmneziaVPN
+-    )
+-endif()
 -
  # install drivers
  if (WIN32)
diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index fb38aeb30ea5..e67578db1b82 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -22,13 +22,13 @@ let
   # Even minor updates can break VPN connections without failing the build.
   amneziawg-go-pinned = amneziawg-go.overrideAttrs (
     finalAttrs: _: {
-      version = "3.0.1";
+      version = "3.1.20260814";
 
       src = fetchFromGitHub {
         owner = "amnezia-vpn";
         repo = "amneziawg-go";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-wtjUJSTDWWgJLedyQPlPa+TtOztciyDWIbyZ24N5ELM=";
+        hash = "sha256-HMmbKd1wYzotB+GAZ8GulyJmX7+XUnXOEerab0OCPO8=";
       };
 
       vendorHash = "sha256-Y2dCwlKMVLrkzDcNKyCPxFJwMbCA2mQKkakvzwbamCY=";
@@ -84,7 +84,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amnezia-vpn";
-  version = "5.0.0.5";
+  version = "5.0.1.5";
 
   __structuredAttrs = true;
 
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amnezia-vpn";
     repo = "amnezia-client";
     tag = finalAttrs.version;
-    hash = "sha256-knQgGyNkOV9CX1I0hJ8xEMRENBV35E2DwWUOgby3iUo=";
+    hash = "sha256-pSuKAv/Vy4k9kCotIzN1g5NbnyUG/6hDeuQQcGOt5Ow=";
     fetchSubmodules = true;
     # Preserve VCS metadata needed by the build before .git is removed.
     postCheckout = ''
diff --git a/pkgs/by-name/am/amnezia-vpn/xray-lib.nix b/pkgs/by-name/am/amnezia-vpn/xray-lib.nix
index 2d1208196349..9d8876d18a3e 100644
--- a/pkgs/by-name/am/amnezia-vpn/xray-lib.nix
+++ b/pkgs/by-name/am/amnezia-vpn/xray-lib.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "amnezia-xray";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amnezia-xray-bindings";
     tag = "v${version}";
-    hash = "sha256-kGtRw5Ic/++1ehwLToZ96WfC3ULp+DIsPYArqjL06ck=";
+    hash = "sha256-lvU3bDzd5kgYl5DjdglnQzgjPwhtczxWu6LyxeVvVXE=";
   };
 
-  vendorHash = "sha256-JAHpQUMQT6tJKwGld0QCobDxgLVujA4KHkhOLXHS65w=";
+  vendorHash = "sha256-L05GHzj9lyFAm9JgR8ZDQf+2auumug6PcoD1F4ozk3E=";
 
   env.CGO_ENABLED = 1;
 
