From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scalablevectorsearch: init at 0.4.0
Date: Sat, 30 May 2026 19:16:43 +0000
Message-ID: <526088.patch.fa67719a95c4@nixpkgs.nixlore.dev>
In-Reply-To: <526088@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088/commits/fa67719a95c443be9767f59b7f0a18eec2c954e5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Harinn <prinn.dev@pm.me>
---
 .../scalablevectorsearch/external-libs.patch  | 94 +++++++++++++++++++
 .../sc/scalablevectorsearch/package.nix       | 57 +++++++++++
 .../scalablevectorsearch/tomlplusplus.patch   | 37 ++++++++
 3 files changed, 188 insertions(+)
 create mode 100644 pkgs/by-name/sc/scalablevectorsearch/external-libs.patch
 create mode 100644 pkgs/by-name/sc/scalablevectorsearch/package.nix
 create mode 100644 pkgs/by-name/sc/scalablevectorsearch/tomlplusplus.patch

diff --git a/pkgs/by-name/sc/scalablevectorsearch/external-libs.patch b/pkgs/by-name/sc/scalablevectorsearch/external-libs.patch
new file mode 100644
index 000000000000..744690fb73a7
--- /dev/null
+++ b/pkgs/by-name/sc/scalablevectorsearch/external-libs.patch
@@ -0,0 +1,94 @@
+diff --git a/cmake/eve.cmake b/cmake/eve.cmake
+index ae24bdd..39e88c6 100644
+--- a/cmake/eve.cmake
++++ b/cmake/eve.cmake
+@@ -12,13 +12,7 @@
+ # See the License for the specific language governing permissions and
+ # limitations under the License.
+ 
+-Include(FetchContent)
+-FetchContent_Declare(
+-    eve
+-    GIT_REPOSITORY https://github.com/jfalcou/eve
+-    GIT_TAG v2023.02.15
+-)
+ 
++find_package(eve REQUIRED)
+ set(EVE_BUILD_TEST OFF)
+-FetchContent_MakeAvailable(eve)
+ target_link_libraries(${SVS_LIB} INTERFACE eve::eve)
+diff --git a/cmake/fmt.cmake b/cmake/fmt.cmake
+index c6b6ba1..62688b4 100644
+--- a/cmake/fmt.cmake
++++ b/cmake/fmt.cmake
+@@ -13,10 +13,5 @@
+ 
+ set(CMAKE_POSITION_INDEPENDENT_CODE YES)
+ set(FMT_INSTALL YES)
+-FetchContent_Declare(
+-    fmt
+-    GIT_REPOSITORY https://github.com/fmtlib/fmt
+-    GIT_TAG 12.1.0
+-)
+-FetchContent_MakeAvailable(fmt)
++find_package(fmt REQUIRED)
+ target_link_libraries(${SVS_LIB} INTERFACE fmt::fmt)
+diff --git a/cmake/robin-map.cmake b/cmake/robin-map.cmake
+index 974f118..9fd880b 100644
+--- a/cmake/robin-map.cmake
++++ b/cmake/robin-map.cmake
+@@ -12,14 +12,7 @@
+ # See the License for the specific language governing permissions and
+ # limitations under the License.
+ 
+-Include(FetchContent)
+-FetchContent_Declare(
+-    RobinMap
+-    GIT_REPOSITORY https://github.com/Tessil/robin-map
+-    GIT_TAG v1.4.0
+-)
+-
++find_package(tsl-robin-map REQUIRED)
+ set(TSL_ROBIN_MAP_ENABLE_INSTALL ON CACHE BOOL "Enable robin-map install logic" FORCE)
+ 
+-FetchContent_MakeAvailable(RobinMap)
+ target_link_libraries(${SVS_LIB} INTERFACE tsl::robin_map)
+diff --git a/cmake/spdlog.cmake b/cmake/spdlog.cmake
+index 263fcc8..030fd5b 100644
+--- a/cmake/spdlog.cmake
++++ b/cmake/spdlog.cmake
+@@ -29,12 +29,7 @@ set(CMAKE_CXX_STANDARD ${SVS_CXX_STANDARD})
+ set(SPDLOG_INSTALL YES CACHE BOOL "" FORCE)
+ set(SPDLOG_FMT_EXTERNAL YES CACHE BOOL "" FORCE)
+ 
+-FetchContent_Declare(
+-    spdlog
+-    GIT_REPOSITORY https://github.com/gabime/spdlog
+-    GIT_TAG v1.15.3
+-)
+-FetchContent_MakeAvailable(spdlog)
++find_package(spdlog REQUIRED)
+ target_link_libraries(${SVS_LIB} INTERFACE spdlog::spdlog)
+ 
+ set(CMAKE_CXX_STANDARD ${PRESET_CMAKE_CXX_STANDARD})
+diff --git a/cmake/toml.cmake b/cmake/toml.cmake
+index 626e221..aa42f21 100644
+--- a/cmake/toml.cmake
++++ b/cmake/toml.cmake
+@@ -21,15 +21,8 @@ include(FetchContent)
+ # This hopefully allows us to modify our CMake infrastructure after an
+ # initial configuration without the patch being applied again and failing.
+ set(TOML_PATCH "${CMAKE_CURRENT_LIST_DIR}/patches/tomlplusplus_v330.patch")
+-FetchContent_Declare(
+-    tomlplusplus
+-    GIT_REPOSITORY https://github.com/marzer/tomlplusplus.git
+-    GIT_TAG        v3.3.0
+-    PATCH_COMMAND
+-    ${CMAKE_CURRENT_LIST_DIR}/patches/apply_patch_toml.sh ${TOML_PATCH}
+-)
+ 
++find_package(tomlplusplus REQUIRED)
+ # Set the override variable to enable toml++ installation.
+ set(TOMLPLUSPLUS_INSTALL ON)
+-FetchContent_MakeAvailable(tomlplusplus)
+ target_link_libraries(${SVS_LIB} INTERFACE tomlplusplus::tomlplusplus)
diff --git a/pkgs/by-name/sc/scalablevectorsearch/package.nix b/pkgs/by-name/sc/scalablevectorsearch/package.nix
new file mode 100644
index 000000000000..8f3e96a6871a
--- /dev/null
+++ b/pkgs/by-name/sc/scalablevectorsearch/package.nix
@@ -0,0 +1,57 @@
+{
+  cmake,
+  eve,
+  fetchFromGitHub,
+  fmt,
+  lib,
+  robin-map,
+  spdlog,
+  stdenv,
+  tomlplusplus,
+}:
+
+let
+  # ScalableVectorSearch requires a custom patched version of toml++.
+  # https://github.com/intel/ScalableVectorSearch/blob/main/cmake/patches/tomlplusplus_v330.patch
+  tomlplusplus' = (
+    tomlplusplus.overrideAttrs (final: prev: { patches = prev.patches ++ [ ./tomlplusplus.patch ]; })
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scalablevectorsearch";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "ScalableVectorSearch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JoNUKOrFMDVz69/4WkEprL+EfTxcCF6sfwRk6Kf5x1E=";
+  };
+
+  patches = [ ./external-libs.patch ];
+
+  nativeBuildInputs = [ cmake ];
+
+  propagatedBuildInputs = [
+    eve
+    fmt
+    robin-map
+    spdlog
+    tomlplusplus'
+  ];
+
+  meta = {
+    changelog = "https://github.com/intel/ScalableVectorSearch/blob/${finalAttrs.src.tag}/NEWS.md";
+    description = "Intel's Scalable Vector Search library";
+    homepage = "https://github.com/intel/ScalableVectorSearch";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      hythera
+      miniharinn
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/sc/scalablevectorsearch/tomlplusplus.patch b/pkgs/by-name/sc/scalablevectorsearch/tomlplusplus.patch
new file mode 100644
index 000000000000..27466ef00b5d
--- /dev/null
+++ b/pkgs/by-name/sc/scalablevectorsearch/tomlplusplus.patch
@@ -0,0 +1,37 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1179d37..59cf878 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -31,7 +31,8 @@ target_include_directories(
+ target_compile_features(tomlplusplus_tomlplusplus INTERFACE cxx_std_17)
+
+ # ---- Install rules and examples ----
+-if(PROJECT_IS_TOP_LEVEL)
++option(TOMLPLUSPLUS_INSTALL "Enable cmake installation" OFF)
++if(TOMLPLUSPLUS_INSTALL OR PROJECT_IS_TOP_LEVEL)
+   include(cmake/install-rules.cmake)
+   option(BUILD_EXAMPLES "Build examples tree." OFF)
+   if(BUILD_EXAMPLES)
+diff --git a/include/toml++/impl/make_node.h b/include/toml++/impl/make_node.h
+index 4b754b7..5ebc665 100644
+--- a/include/toml++/impl/make_node.hpp
++++ b/include/toml++/impl/make_node.hpp
+@@ -134,6 +134,18 @@ TOML_IMPL_NAMESPACE_START
+ 		return node_ptr{ make_node_impl(static_cast<T&&>(val), flags) };
+ 	}
+
++	TOML_NODISCARD
++	inline node_ptr make_node(node_ptr&& val, value_flags flags = preserve_source_value_flags)
++	{
++        return std::move(val);
++	}
++
++	TOML_NODISCARD
++	inline node_ptr make_node(const node_ptr& val, value_flags flags = preserve_source_value_flags)
++	{
++        return make_node(*val);
++	}
++
+ 	template <typename... T>
+ 	struct emplaced_type_of_
+ 	{
