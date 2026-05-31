From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey-json: init at 1.0.2-unstable-2026-06-09
Date: Sun, 31 May 2026 16:18:22 +0000
Message-ID: <526411.patch.5ec62eafa4c8@nixpkgs.nixlore.dev>
In-Reply-To: <526411@nixpkgs.nixlore.dev>
References: <526411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526411/commits/5ec62eafa4c8264841a1575fa3995cc91087ca53
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/valkey-json/external-libs.patch        | 26 +++++++++
 pkgs/by-name/va/valkey-json/package.nix       | 55 +++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/va/valkey-json/external-libs.patch
 create mode 100644 pkgs/by-name/va/valkey-json/package.nix

diff --git a/pkgs/by-name/va/valkey-json/external-libs.patch b/pkgs/by-name/va/valkey-json/external-libs.patch
new file mode 100644
index 000000000000..7e74e7344ee2
--- /dev/null
+++ b/pkgs/by-name/va/valkey-json/external-libs.patch
@@ -0,0 +1,26 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3c0afed..8617a12 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -201,20 +198,7 @@ set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${CFLAGS} ${ADDITIONAL_FLAGS}")
+ message("CMAKE_C_FLAGS: ${CMAKE_C_FLAGS}")
+ message("CMAKE_CXX_FLAGS: ${CMAKE_CXX_FLAGS}")
+ 
+-# Fetch RapidJSON
+-FetchContent_Declare(
+-    rapidjson
+-    GIT_REPOSITORY https://github.com/Tencent/rapidjson.git
+-    GIT_TAG ebd87cb468fb4cb060b37e579718c4a4125416c1
+-)
+-
+-# Disable RapidJSON tests and examples
+-set(RAPIDJSON_BUILD_TESTS OFF CACHE BOOL "Build rapidjson tests" FORCE)
+-set(RAPIDJSON_BUILD_EXAMPLES OFF CACHE BOOL "Build rapidjson examples" FORCE)
+-set(RAPIDJSON_BUILD_DOC OFF CACHE BOOL "Build rapidjson documentation" FORCE)
+-
+-# Make Rapidjson available
+-FetchContent_MakeAvailable(rapidjson)
++find_package(RapidJSON REQUIRED)
+ 
+ add_subdirectory(src)
+ 
diff --git a/pkgs/by-name/va/valkey-json/package.nix b/pkgs/by-name/va/valkey-json/package.nix
new file mode 100644
index 000000000000..b457398d4385
--- /dev/null
+++ b/pkgs/by-name/va/valkey-json/package.nix
@@ -0,0 +1,55 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  rapidjson,
+  stdenv,
+  valkey,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "valkey-json";
+  version = "1.0.2-unstable-2026-06-09";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "valkey-io";
+    repo = "valkey-json";
+    rev = "8ff1f53b7db9a5d69c716b6b4a6bdb4fefc63a9e";
+    hash = "sha256-mOn/Y121sC8vTnPTxYnM4DAW9INvgrHeOvXY3gyPrUQ=";
+  };
+
+  patches = [
+    ./external-libs.patch
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "VALKEY_SERVER_PATH" "${valkey}/bin/valkey-server")
+    (lib.cmakeFeature "VALKEY_MODULE_H_PATH" "${valkey.src}/src/valkeymodule.h")
+    (lib.cmakeBool "ENABLE_UNIT_TESTS" false)
+    (lib.cmakeBool "ENABLE_INTEGRATION_TESTS" false)
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=implicit-const-int-float-conversion";
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ rapidjson ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp src/libjson.* $out/lib
+  '';
+
+  meta = {
+    changelog = "https://github.com/valkey-io/valkey-json/blob/${finalAttrs.version}/00-RELEASENOTES";
+    description = "Module which provides native JSON support for Valkey";
+    homepage = "https://github.com/valkey-io/valkey-json";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    teams = [ lib.teams.redis ];
+  };
+})
