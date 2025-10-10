From: "Philipp Mildenberger" <philipp@mildenberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] LAStools: update to 2.0.3-unstable-2025-09-15
Date: Fri, 10 Oct 2025 15:30:27 +0000
Message-ID: <450710.patch.8f7a3ecc57b7@nixpkgs.nixlore.dev>
In-Reply-To: <450710@nixpkgs.nixlore.dev>
References: <450710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450710/commits/8f7a3ecc57b74e8f7cbf58e4d4432d19e6d0e582
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/LAStools/drop-64-suffix.patch | 15 +++++++--------
 pkgs/by-name/la/LAStools/package.nix          | 10 ++++------
 2 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/la/LAStools/drop-64-suffix.patch b/pkgs/by-name/la/LAStools/drop-64-suffix.patch
index 2090baeb3b2b..690dca488ae8 100644
--- a/pkgs/by-name/la/LAStools/drop-64-suffix.patch
+++ b/pkgs/by-name/la/LAStools/drop-64-suffix.patch
@@ -1,13 +1,12 @@
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -32,6 +32,6 @@ endforeach(TARGET)
- foreach(TARGET ${ALL_TARGETS})
- 	target_link_libraries(${TARGET} LASlib)
- 	set_target_properties(${TARGET} PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../bin64)
--	set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET}64)
-+	set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET})
- 	install(TARGETS ${TARGET} RUNTIME DESTINATION bin)
+@@ -40,6 +40,6 @@ foreach(TARGET ${ALL_TARGETS})
+   set_property(TARGET ${TARGET} PROPERTY CXX_STANDARD 17)
+   target_link_libraries(${TARGET} LASlib ${CMAKE_DL_LIBS})
+   set_target_properties(${TARGET} PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../bin64)
+-  set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET}64)
++  set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET})
+   install(TARGETS ${TARGET} RUNTIME DESTINATION bin)
  endforeach(TARGET)
--- 
 2.28.0
 
diff --git a/pkgs/by-name/la/LAStools/package.nix b/pkgs/by-name/la/LAStools/package.nix
index 01fad7345a55..faebb493af88 100644
--- a/pkgs/by-name/la/LAStools/package.nix
+++ b/pkgs/by-name/la/LAStools/package.nix
@@ -5,15 +5,15 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "LAStools";
-  version = "2.0.3";
+  version = "2.0.3-unstable-2025-09-15";
 
   src = fetchFromGitHub {
     owner = "LAStools";
     repo = "LAStools";
-    rev = "v${version}";
-    sha256 = "sha256-IyZjM8YvIVB0VPNuEhmHHw7EuKw5RanB2qhCnBD1fRY=";
+    rev = "718f0032e14499a0fa54f6ecef483ab98a6da286";
+    sha256 = "sha256-j8K6aB7uYWEQtefOj2gPGuplBY61SryKJtdFmoBBv9o=";
   };
 
   patches = [
@@ -30,8 +30,6 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  cmakeFlags = [ (lib.strings.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];
-
   meta = with lib; {
     description = "Software for rapid LiDAR processing";
     homepage = "http://lastools.org/";
