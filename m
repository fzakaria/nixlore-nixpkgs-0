From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] yoga: init at 3.2.1
Date: Wed, 04 Nov 2026 13:27:01 +0000
Message-ID: <583190.patch.3ed0605b1cbe@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/3ed0605b1cbefc44ca9b3a0d2bc9fab45b4ab86d
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoga/package.nix           | 41 ++++++++++++++++++++++
 pkgs/by-name/yo/yoga/yoga-find-gtest.patch | 24 +++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/yo/yoga/package.nix
 create mode 100644 pkgs/by-name/yo/yoga/yoga-find-gtest.patch

diff --git a/pkgs/by-name/yo/yoga/package.nix b/pkgs/by-name/yo/yoga/package.nix
new file mode 100644
index 000000000000..f317aceb21ef
--- /dev/null
+++ b/pkgs/by-name/yo/yoga/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  gtest,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yoga";
+  version = "3.2.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "react";
+    repo = "yoga";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y7tLHOfZ/S5ZAdtL8TXTNMwj76QH+alYBaI8e3Wc4iU=";
+  };
+
+  buildInputs = [ gtest ];
+  nativeBuildInputs = [ cmake ];
+
+  patches = [ ./yoga-find-gtest.patch ];
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_FLAGS=-Wno-error=array-bounds"
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Yoga is an embeddable layout engine targeting web standards.";
+    homepage = "https://github.com/react/yoga";
+    license = licenses.mit;
+    maintainers = with maintainers; [ arntanguy ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
diff --git a/pkgs/by-name/yo/yoga/yoga-find-gtest.patch b/pkgs/by-name/yo/yoga/yoga-find-gtest.patch
new file mode 100644
index 000000000000..f3cf1fb1a174
--- /dev/null
+++ b/pkgs/by-name/yo/yoga/yoga-find-gtest.patch
@@ -0,0 +1,24 @@
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index c48bfb9f..91eaa338 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -15,11 +15,14 @@ set(YOGA_ROOT ${CMAKE_CURRENT_SOURCE_DIR}/..)
+ include(${YOGA_ROOT}/cmake/project-defaults.cmake)
+ 
+ # Fetch GTest
+-FetchContent_Declare(
+-  googletest
+-  URL https://github.com/google/googletest/archive/refs/tags/release-1.12.1.zip
+-)
+-FetchContent_MakeAvailable(googletest)
++find_package(GTest QUIET)
++if(NOT GTest_FOUND)
++  FetchContent_Declare(
++    googletest
++    URL https://github.com/google/googletest/archive/refs/tags/release-1.12.1.zip
++  )
++  FetchContent_MakeAvailable(googletest)
++endif()
+ 
+ add_subdirectory(${YOGA_ROOT}/yoga ${CMAKE_CURRENT_BINARY_DIR}/yoga)
+ 
