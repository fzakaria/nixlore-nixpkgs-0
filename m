From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.mlx: clean nanobind use
Date: Sun, 10 May 2026 00:22:02 +0000
Message-ID: <518530.patch.922e051c2449@nixpkgs.nixlore.dev>
In-Reply-To: <518530@nixpkgs.nixlore.dev>
References: <518530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518530/commits/922e051c2449451e7282837128dc497a8745412a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 9f22360363e3..30936b0da24d 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   replaceVars,
-  nanobind,
 
   # build-system
   cmake,
@@ -14,6 +13,7 @@
   # buildInputs
   apple-sdk,
   fmt,
+  nanobind,
   nlohmann_json,
   # linux-only
   openblas,
@@ -93,9 +93,6 @@ buildPythonPackage (finalAttrs: {
         (lib.cmakeBool "USE_SYSTEM_FMT" true)
         (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
         (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${lib.getDev nlohmann_json}/include/nlohmann")
-
-        # Cmake cannot find nanobind-config.cmake by itself
-        (lib.cmakeFeature "nanobind_DIR" "${nanobind}/${python.sitePackages}/nanobind/cmake")
       ]
       ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
         (lib.cmakeBool "MLX_ENABLE_X64_MAC" true)
@@ -111,6 +108,7 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [
     fmt
+    nanobind
     nlohmann_json
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
