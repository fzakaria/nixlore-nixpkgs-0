From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] cmocka: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:56 +0000
Message-ID: <447520.patch.ca84ceb00451@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/ca84ceb00451ef8466198e73be08e19a49535c57
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmocka/fix-cygwin-build.patch | 59 +++++++++++++++++++
 pkgs/by-name/cm/cmocka/package.nix            |  3 +-
 2 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/cm/cmocka/fix-cygwin-build.patch

diff --git a/pkgs/by-name/cm/cmocka/fix-cygwin-build.patch b/pkgs/by-name/cm/cmocka/fix-cygwin-build.patch
new file mode 100644
index 000000000000..5e88d13b9c8d
--- /dev/null
+++ b/pkgs/by-name/cm/cmocka/fix-cygwin-build.patch
@@ -0,0 +1,59 @@
+diff --git a/cmake/Modules/AddCMockaTest.cmake b/cmake/Modules/AddCMockaTest.cmake
+index 12fbd79..c619639 100644
+--- a/cmake/Modules/AddCMockaTest.cmake
++++ b/cmake/Modules/AddCMockaTest.cmake
+@@ -123,17 +123,21 @@ function(ADD_CMOCKA_TEST_ENVIRONMENT _TARGET_NAME)
+     if (WIN32 OR CYGWIN OR MINGW OR MSVC)
+         file(TO_NATIVE_PATH "${cmocka-library_BINARY_DIR}" CMOCKA_DLL_PATH)
+ 
+-        if (TARGET_SYSTEM_EMULATOR)
+-            set(DLL_PATH_ENV "WINEPATH=${CMOCKA_DLL_PATH};$ENV{WINEPATH}")
++        if (CYGWIN)
++            set(DLL_PATH_ENV "PATH=${CMOCKA_DLL_PATH}:$ENV{PATH}")
+         else()
+-            set(DLL_PATH_ENV "PATH=${CMOCKA_DLL_PATH}\\${CMAKE_BUILD_TYPE};$ENV{PATH}")
++            if (TARGET_SYSTEM_EMULATOR)
++                set(DLL_PATH_ENV "WINEPATH=${CMOCKA_DLL_PATH};$ENV{WINEPATH}")
++            else()
++                set(DLL_PATH_ENV "PATH=${CMOCKA_DLL_PATH}\\${CMAKE_BUILD_TYPE};$ENV{PATH}")
++            endif()
++            #
++            # IMPORTANT NOTE: The set_tests_properties(), below, internally
++            # stores its name/value pairs with a semicolon delimiter.
++            # because of this we must protect the semicolons in the path
++            #
++            string(REPLACE ";" "\\;" DLL_PATH_ENV "${DLL_PATH_ENV}")
+         endif()
+-        #
+-        # IMPORTANT NOTE: The set_tests_properties(), below, internally
+-        # stores its name/value pairs with a semicolon delimiter.
+-        # because of this we must protect the semicolons in the path
+-        #
+-        string(REPLACE ";" "\\;" DLL_PATH_ENV "${DLL_PATH_ENV}")
+ 
+         set_tests_properties(${_TARGET_NAME}
+                              PROPERTIES
+diff --git a/example/mock/chef_wrap/CMakeLists.txt b/example/mock/chef_wrap/CMakeLists.txt
+index 205ccd4..0b8b98d 100644
+--- a/example/mock/chef_wrap/CMakeLists.txt
++++ b/example/mock/chef_wrap/CMakeLists.txt
+@@ -15,6 +15,4 @@ set_target_properties(waiter_test_wrap
+         PROPERTIES
+         LINK_FLAGS  "-Wl,--wrap=chef_cook"
+ )
+-if (WIN32 OR MINGW OR CYGWIN)
+-    set_tests_properties(waiter_test_wrap PROPERTIES ENVIRONMENT "PATH=${DLL_PATH_ENV}")
+-endif (WIN32 OR MINGW OR CYGWIN)
++add_cmocka_test_environment(waiter_test_wrap)
+diff --git a/example/mock/uptime/CMakeLists.txt b/example/mock/uptime/CMakeLists.txt
+index 967185f..8e047e3 100644
+--- a/example/mock/uptime/CMakeLists.txt
++++ b/example/mock/uptime/CMakeLists.txt
+@@ -13,6 +13,7 @@ add_cmocka_test(test_uptime
+                 SOURCES test_uptime.c
+                 COMPILE_OPTIONS ${DEFAULT_C_COMPILE_FLAGS}
+                 LINK_LIBRARIES cmocka::cmocka)
++add_cmocka_test_environment(test_uptime)
+ set_property(TARGET
+                  test_uptime
+              PROPERTY
diff --git a/pkgs/by-name/cm/cmocka/package.nix b/pkgs/by-name/cm/cmocka/package.nix
index baeea60c9fca..1b8772fb7fe8 100644
--- a/pkgs/by-name/cm/cmocka/package.nix
+++ b/pkgs/by-name/cm/cmocka/package.nix
@@ -16,7 +16,8 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./uintptr_t.patch
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;
 
   nativeBuildInputs = [ cmake ];
 
