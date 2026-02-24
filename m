From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heaptrack: fix build with boost 1.89
Date: Tue, 24 Feb 2026 23:44:39 +0000
Message-ID: <493847.patch.1e6073cf9d25@nixpkgs.nixlore.dev>
In-Reply-To: <493847@nixpkgs.nixlore.dev>
References: <493847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493847/commits/1e6073cf9d25ba66b09527d847d31a50ddd29625
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heaptrack/boost-189.patch | 26 +++++++++++++++++++++++
 pkgs/by-name/he/heaptrack/package.nix     |  5 ++++-
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/he/heaptrack/boost-189.patch

diff --git a/pkgs/by-name/he/heaptrack/boost-189.patch b/pkgs/by-name/he/heaptrack/boost-189.patch
new file mode 100644
index 000000000000..463a8e1015db
--- /dev/null
+++ b/pkgs/by-name/he/heaptrack/boost-189.patch
@@ -0,0 +1,26 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b859fbd..4ed051c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -25,7 +25,7 @@ if (APPIMAGE_BUILD)
+ endif()
+
+ include(FeatureSummary)
+-find_package(Boost 1.60.0 ${REQUIRED_IN_APPIMAGE} COMPONENTS system filesystem iostreams container)
++find_package(Boost 1.60.0 ${REQUIRED_IN_APPIMAGE} COMPONENTS filesystem iostreams container)
+ set_package_properties(Boost PROPERTIES TYPE RECOMMENDED PURPOSE "Boost container libraries can greatly improve performance (via pmr allocators)")
+ find_package(Threads REQUIRED)
+ find_package(ZLIB REQUIRED)
+diff --git a/src/analyze/CMakeLists.txt b/src/analyze/CMakeLists.txt
+index 8e16ff2..340eb7f 100644
+--- a/src/analyze/CMakeLists.txt
++++ b/src/analyze/CMakeLists.txt
+@@ -2,7 +2,7 @@ if (ECM_FOUND)
+     include(ECMEnableSanitizers)
+ endif()
+
+-find_package(Boost 1.41.0 REQUIRED COMPONENTS iostreams program_options system filesystem)
++find_package(Boost 1.41.0 REQUIRED COMPONENTS iostreams program_options filesystem)
+
+ configure_file(analyze_config.h.cmake ${CMAKE_CURRENT_BINARY_DIR}/analyze_config.h)
+
diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
index a080189e4f68..e1b45533a019 100644
--- a/pkgs/by-name/he/heaptrack/package.nix
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -25,7 +25,10 @@ stdenv.mkDerivation {
     hash = "sha256-8NLpp/+PK3wIB5Sx0Z1185DCDQ18zsGj9Wp5YNKgX8E=";
   };
 
-  patches = [ ./cmake-minimum-required.patch ];
+  patches = [
+    ./boost-189.patch
+    ./cmake-minimum-required.patch
+  ];
 
   nativeBuildInputs = [
     cmake
