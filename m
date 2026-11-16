From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dotwriter: init at 0-unstable-2022-01-10
Date: Mon, 16 Nov 2026 02:16:55 +0000
Message-ID: <588853.patch.c04013eb9852@nixpkgs.nixlore.dev>
In-Reply-To: <588853@nixpkgs.nixlore.dev>
References: <588853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588853/commits/c04013eb9852347716b1ab8587aeb3973801cb4e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/dotwriter/fix-install-paths.patch      | 17 +++++++
 pkgs/by-name/do/dotwriter/package.nix         | 47 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/do/dotwriter/fix-install-paths.patch
 create mode 100644 pkgs/by-name/do/dotwriter/package.nix

diff --git a/pkgs/by-name/do/dotwriter/fix-install-paths.patch b/pkgs/by-name/do/dotwriter/fix-install-paths.patch
new file mode 100644
index 000000000000..dde07ca227c5
--- /dev/null
+++ b/pkgs/by-name/do/dotwriter/fix-install-paths.patch
@@ -0,0 +1,17 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index fad4d56..b5428c4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -27,10 +27,10 @@ set_target_properties(${PROJECT_NAME} PROPERTIES
+ 
+ target_include_directories(${PROJECT_NAME} INTERFACE 
+     $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/lib>
++    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
+ )
+ 
+ install(TARGETS ${PROJECT_NAME}
+-    DESTINATION ${CMAKE_INSTALL_LIBDIR}
+-    ARCHIVE DESTINATION build/
++    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
+     PUBLIC_HEADER DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
+ )
diff --git a/pkgs/by-name/do/dotwriter/package.nix b/pkgs/by-name/do/dotwriter/package.nix
new file mode 100644
index 000000000000..51c9b261d50d
--- /dev/null
+++ b/pkgs/by-name/do/dotwriter/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  unstableGitUpdater,
+  hailort_4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dotwriter";
+  version = "0-unstable-2022-01-10";
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "hailo-ai";
+    repo = "DotWriter";
+    rev = "e5fa8f281adca10dd342b1d32e981499b8681daf";
+    hash = "sha256-1cJ23AqM+9aYxGVM07nkkY77xClii4znVMCFbf+Sdio=";
+  };
+
+  patches = [
+    # use standard library pathss
+    ./fix-install-paths.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "DotWriter is a C++ API for creating DOT files for use with tools such as GraphViz";
+    homepage = "https://github.com/hailo-ai/DotWriter";
+    license = lib.licenses.mit;
+    mainProgram = "dotwriter";
+    platforms = lib.platforms.all;
+    inherit (hailort_4.meta) maintainers;
+  };
+})
