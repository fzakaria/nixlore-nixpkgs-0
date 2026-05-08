From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radiotray-ng: bump to C++17 to fix link against jsoncpp 1.9.7
Date: Fri, 08 May 2026 10:26:04 +0000
Message-ID: <518004.patch.efc938433a90@nixpkgs.nixlore.dev>
In-Reply-To: <518004@nixpkgs.nixlore.dev>
References: <518004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518004/commits/efc938433a90946de9f30ee6e68ae04881cb630d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radiotray-ng/package.nix       |  5 ++++-
 pkgs/by-name/ra/radiotray-ng/tests-c++17.patch | 12 ------------
 2 files changed, 4 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/by-name/ra/radiotray-ng/tests-c++17.patch

diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
index 10195ae3446e..fd13e9e97291 100644
--- a/pkgs/by-name/ra/radiotray-ng/package.nix
+++ b/pkgs/by-name/ra/radiotray-ng/package.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./no-dl-googletest.patch
-    ./tests-c++17.patch
   ];
 
   postPatch = ''
@@ -96,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
     done
     substituteInPlace package/CMakeLists.txt --replace /etc/xdg/autostart $out/etc/xdg/autostart
 
+    # jsoncpp 1.9.7 only exports std::string_view overloads under C++17
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(CMAKE_CXX_STANDARD 14)" "set(CMAKE_CXX_STANDARD 17)"
+
     # We don't find the radiotray-ng-notification icon otherwise
     substituteInPlace data/radiotray-ng.desktop \
       --replace radiotray-ng-notification radiotray-ng-on
diff --git a/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch b/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch
deleted file mode 100644
index 234de3ff40f7..000000000000
--- a/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
-index 58ab5c2..4f56a25 100644
---- a/tests/CMakeLists.txt
-+++ b/tests/CMakeLists.txt
-@@ -1,5 +1,7 @@
- include(GoogleTest)
- 
-+set(CMAKE_CXX_STANDARD 17)
-+
- function(add_gmock_test target)
-     add_executable(${target} ${ARGN})
-     target_link_libraries(${target} config playlist bookmarks event_bus ${GMOCK_BOTH_LIBRARIES} ${XDG_BASEDIR_LIBRARIES} ${Boost_LIBRARIES} ${CURL_LIBRARIES} ${JSONCPP_LIBRARIES} pthread)
