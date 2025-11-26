From: "Atlas Yu" <pseudoc@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] intel-npu-driver: update to 1.26.0
Date: Wed, 26 Nov 2025 17:19:23 +0000
Message-ID: <465316.patch.3b953572fa2c@nixpkgs.nixlore.dev>
In-Reply-To: <465316@nixpkgs.nixlore.dev>
References: <465316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465316/commits/3b953572fa2c54163b62d5e0d22691c0752a7a80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix building the third party library yaml-cpp:
- Compatibility with CMake < 3.5 has been removed from CMake.

(cherry picked from commit 27a07b0ca9c40f5f6a4326aafc842f5b700c3cca)
---
 pkgs/by-name/in/intel-npu-driver/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index 8428bd01bef2..9f5680d1bb40 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-npu-driver";
-  version = "1.24.0";
+  version = "1.26.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "linux-npu-driver";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-pnQ4OV+7bKivhS5lVmdz5Zb9kqaSJK0eK0lK+68wzYU=";
+    hash = "sha256-f3GxvYBfCCK6EGASuHrevFEVcBAyKyWXaIvSNcNcSZQ=";
   };
 
   buildInputs = [
@@ -43,6 +43,11 @@ stdenv.mkDerivation rec {
     rm -rf third_party/level-zero
     rm third_party/cmake/level-zero.cmake
     rm third_party/cmake/FindLevelZero.cmake
+
+    substituteInPlace third_party/yaml-cpp/CMakeLists.txt --replace-fail \
+      "cmake_minimum_required" \
+      "# cmake_minimum_required"
+
     substituteInPlace third_party/CMakeLists.txt --replace-fail \
       "include(cmake/level-zero.cmake)" \
       ""
