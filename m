From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clang-uml: fix darwin build LibUnwindSetup dep
Date: Sun, 02 Nov 2025 21:05:22 +0000
Message-ID: <457905.patch.c5a9d8c4b952@nixpkgs.nixlore.dev>
In-Reply-To: <457905@nixpkgs.nixlore.dev>
References: <457905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457905/commits/c5a9d8c4b95203c13ec39f410771d3e332e68f5d
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clang-uml/darwin-system-libunwind.patch   | 29 +++++++++++++++++++
 pkgs/by-name/cl/clang-uml/package.nix         |  4 +++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/cl/clang-uml/darwin-system-libunwind.patch

diff --git a/pkgs/by-name/cl/clang-uml/darwin-system-libunwind.patch b/pkgs/by-name/cl/clang-uml/darwin-system-libunwind.patch
new file mode 100644
index 000000000000..181a088f9e6c
--- /dev/null
+++ b/pkgs/by-name/cl/clang-uml/darwin-system-libunwind.patch
@@ -0,0 +1,29 @@
+diff --git a/cmake/LibUnwindSetup.cmake b/cmake/LibUnwindSetup.cmake
+index a7cfca9..9f451f4 100644
+--- a/cmake/LibUnwindSetup.cmake
++++ b/cmake/LibUnwindSetup.cmake
+@@ -1,22 +1,7 @@
+ if(APPLE)
+     if(CMAKE_CXX_COMPILER_ID STREQUAL "AppleClang")
+         message(STATUS "AppleClang compiler detected: using system libunwind.")
+-    elseif (CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
+-        if("${CMAKE_SYSTEM_PROCESSOR}" STREQUAL "arm" OR "${CMAKE_SYSTEM_PROCESSOR}" STREQUAL "arm64")
+-            if("${CMAKE_CXX_COMPILER}" MATCHES "/opt/homebrew/")
+-                set(LIBUNWIND_PREFIX "${LLVM_LIBRARY_DIR}/unwind")
+-                message(STATUS "Homebrew Clang compiler detected: using libunwind from ${LIBUNWIND_PREFIX}")
+-            elseif("${CMAKE_CXX_COMPILER}" MATCHES "/opt/local/")
+-                set(LIBUNWIND_PREFIX "${LLVM_LIBRARY_DIR}/libunwind")
+-                message(STATUS "MacPorts Clang compiler detected: using libunwind from ${LIBUNWIND_PREFIX}")
+-            endif()
+-        elseif("${CMAKE_CXX_COMPILER}" MATCHES "/usr/local/opt/" OR "${CMAKE_CXX_COMPILER}" MATCHES "/usr/local/Cellar/")
+-            set(LIBUNWIND_PREFIX "${LLVM_LIBRARY_DIR}")
+-            message(STATUS "Homebrew Clang compiler detected: using libunwind from ${LIBUNWIND_PREFIX}")
+-        elseif("${CMAKE_CXX_COMPILER}" MATCHES "/opt/local/")
+-                set(LIBUNWIND_PREFIX "${LLVM_LIBRARY_DIR}/libunwind")
+-                message(STATUS "MacPorts Clang compiler detected: using libunwind from ${LIBUNWIND_PREFIX}")
+-        endif()
+-        set(LIBUNWIND_LIBRARY ${LIBUNWIND_PREFIX}/libunwind.dylib)
++    else()
++        message(STATUS "Using system libunwind (provided by libSystem).")
+     endif()
+ endif(APPLE)
\ No newline at end of file
diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
index c4cfb5d045df..fd1871133b14 100644
--- a/pkgs/by-name/cl/clang-uml/package.nix
+++ b/pkgs/by-name/cl/clang-uml/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hGjLOyduTc+yOQhO5gDKNfY0fDvbUfvF0FrdjrDheyw=";
   };
 
+  patches = [
+    ./darwin-system-libunwind.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
