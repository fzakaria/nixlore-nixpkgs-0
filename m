From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] CMake: add version target for release script
Date: Sun, 03 Aug 2025 13:21:40 +0000
Message-ID: <430636.patch.24980f347bf4@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/24980f347bf477378b3e0e9016ba6268939a2660
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/CMakeLists.txt                           | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
index d928885e86a0..2b2136ea1658 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
@@ -25,7 +25,10 @@
 # customisation package in tandem.
 #
 cmake_minimum_required(VERSION 3.3 FATAL_ERROR)
-project(calamares-branding LANGUAGES CXX)
+project(calamares-extensions
+    VERSION 1.0.0
+    LANGUAGES CXX
+)
 
 find_package(Calamares 3.2.26 REQUIRED)
 
@@ -64,3 +67,14 @@ calamares_add_module_subdirectory( modules/slowpython )  # Python job
 # which builds a list of explanations; show that list.
 calamares_explain_skipped_modules( ${SKIPPED_MODULES} )
 
+set( CALAMARES_VERSION ${calamares-extensions_VERSION_MAJOR}.${calamares-extensions_VERSION_MINOR}.${calamares-extensions_VERSION_PATCH} )
+# In rare cases we have hotfix-releases with a tweak
+if( calamares-extensions_VERSION_TWEAK )
+    set( CALAMARES_VERSION "${calamares-extensions_VERSION}.${calamares-extensions_VERSION_TWEAK}" )
+endif()
+set( CALAMARES_VERSION_SHORT "${CALAMARES_VERSION}" )
+
+add_custom_target(show-version
+    ${CMAKE_COMMAND} -E echo CALAMARES_VERSION=${CALAMARES_VERSION_SHORT}
+    USES_TERMINAL
+)
