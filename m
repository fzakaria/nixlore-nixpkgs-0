From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey-luajit: init at 1.0.0
Date: Fri, 26 Jun 2026 20:32:11 +0000
Message-ID: <535803.patch.6be8e892e3e1@nixpkgs.nixlore.dev>
In-Reply-To: <535803@nixpkgs.nixlore.dev>
References: <535803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535803/commits/6be8e892e3e154c3e2fe6300fb9f6b03546fd519
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/valkey-luajit/external-libs.patch      | 46 +++++++++++++++++++
 pkgs/by-name/va/valkey-luajit/package.nix     | 43 +++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/va/valkey-luajit/external-libs.patch
 create mode 100644 pkgs/by-name/va/valkey-luajit/package.nix

diff --git a/pkgs/by-name/va/valkey-luajit/external-libs.patch b/pkgs/by-name/va/valkey-luajit/external-libs.patch
new file mode 100644
index 000000000000..9976b34505ce
--- /dev/null
+++ b/pkgs/by-name/va/valkey-luajit/external-libs.patch
@@ -0,0 +1,46 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e56846e..c207b42 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -20,13 +20,13 @@ endif()
+ 
+ set(LUAJIT_SOURCE_DIR ${CMAKE_SOURCE_DIR}/deps/luajit)
+ set(LUAJIT_BUILD_DIR ${CMAKE_BINARY_DIR}/luajit-build)
+-set(LUAJIT_INCLUDE_DIR ${LUAJIT_SOURCE_DIR}/src)
++set(LUAJIT_INCLUDE_DIR @luajit_include@)
+ 
+ # Determine the static lib name
+ if(IS_MACOS)
+-    set(LUAJIT_STATIC_LIB ${LUAJIT_SOURCE_DIR}/src/libluajit.a)
++    set(LUAJIT_STATIC_LIB @luajit_lib@)
+ else()
+-    set(LUAJIT_STATIC_LIB ${LUAJIT_SOURCE_DIR}/src/libluajit.a)
++    set(LUAJIT_STATIC_LIB @luajit_lib@)
+ endif()
+ 
+ # Build LuaJIT using its Makefile
+@@ -80,14 +80,13 @@ add_custom_command(
+     VERBATIM
+ )
+ 
+-add_custom_target(luajit_build DEPENDS ${LUAJIT_STATIC_LIB})
+ 
+ # Create imported target for LuaJIT
+ add_library(luajit STATIC IMPORTED)
+ set_target_properties(luajit PROPERTIES
+     IMPORTED_LOCATION ${LUAJIT_STATIC_LIB}
+ )
+-add_dependencies(luajit luajit_build)
++add_dependencies(luajit)
+ 
+ # ---------------------------------------------------------------------------
+ # Embed FFI Lua files as C string literals
+@@ -151,7 +150,7 @@ target_include_directories(valkeyluajit PRIVATE
+ )
+ 
+ # Ensure embedded FFI header is generated before compiling
+-add_dependencies(valkeyluajit ffi_lua_embed luajit_build)
++add_dependencies(valkeyluajit ffi_lua_embed)
+ 
+ # Link LuaJIT static library
+ # Platform-specific linking to ensure luaopen_ffi and all FFI symbols are exported
diff --git a/pkgs/by-name/va/valkey-luajit/package.nix b/pkgs/by-name/va/valkey-luajit/package.nix
new file mode 100644
index 000000000000..5ead35cd70b0
--- /dev/null
+++ b/pkgs/by-name/va/valkey-luajit/package.nix
@@ -0,0 +1,43 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  luajit,
+  replaceVars,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "valkey-luajit";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "valkey-io";
+    repo = "valkey-luajit";
+    tag = finalAttrs.version;
+    hash = "sha256-8sI9hw3ALEtWNH2tBi1la+21MAv2opRsEcjNeZkTu1g=";
+  };
+
+  patches = [
+    (replaceVars ./external-libs.patch {
+      luajit_include = "${luajit}/include";
+      luajit_lib = "${luajit}/lib/libluajit-5.1.a";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ luajit ];
+
+  meta = {
+    changelog = "https://github.com/valkey-io/valkey-luajit/releases/tag/${finalAttrs.src.tag}";
+    description = "Module which replaces the built-in Lua with LuaJIT for Valkey";
+    homepage = "https://github.com/valkey-io/valkey-luajit";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    teams = [ lib.teams.redis ];
+  };
+})
