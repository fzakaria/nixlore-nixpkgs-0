From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cmake: fix build with cmake 4.5.0
Date: Sat, 21 Nov 2026 04:28:52 +0000
Message-ID: <591147.patch.791a13734dc4@nixpkgs.nixlore.dev>
In-Reply-To: <591147@nixpkgs.nixlore.dev>
References: <591147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591147/commits/791a13734dc442184ed32b23f9797b7ebdd649fa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calf/cmake-4.5-compat.patch | 49 +++++++++++++++++++++
 pkgs/by-name/ca/calf/package.nix            |  5 +++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ca/calf/cmake-4.5-compat.patch

diff --git a/pkgs/by-name/ca/calf/cmake-4.5-compat.patch b/pkgs/by-name/ca/calf/cmake-4.5-compat.patch
new file mode 100644
index 000000000000..e166db803134
--- /dev/null
+++ b/pkgs/by-name/ca/calf/cmake-4.5-compat.patch
@@ -0,0 +1,49 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 8d856d88..8539314e 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -138,8 +138,8 @@ if(USE_LV2)
+     endif()
+ 
+     # Create Lv2 install dir
+-    install(CODE "execute_process(COMMAND \"${CMAKE_COMMAND}\" -E make_directory \"\$ENV{DESTDIR}${LV2DIR_PROJ}\")"
+-            RESULT_VARIABLE calfResult)
++    install(CODE "execute_process(COMMAND \"${CMAKE_COMMAND}\" -E make_directory \"\$ENV{DESTDIR}${LV2DIR_PROJ}\" \
++            RESULT_VARIABLE calfResult)")
+     if(NOT ${calfResult} EQUAL 0)
+         message(FATAL_ERROR "Could not create ${LV2DIR_PROJ}/")
+     endif()
+@@ -148,8 +148,8 @@ if(USE_LV2)
+         COMMAND \"${CMAKE_COMMAND}\" -E ${COPY_ACTION} \
+ 	\"${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}/${PROJECT_NAME}/${LIB_PREFIX}${PROJECT_NAME}${LIB_SUFFIX}\" \
+ 	\"\$ENV{DESTDIR}${LV2DIR_PROJ}/${PROJECT_NAME}${LIB_SUFFIX}\" \
++        RESULT_VARIABLE calfResult \
+         )"
+-        RESULT_VARIABLE calfResult
+     )
+     if(NOT ${calfResult} EQUAL 0)
+         message(FATAL_ERROR "Could not create ${LV2DIR_PROJ}/${PROJECT_NAME}${LIB_SUFFIX}")
+@@ -159,8 +159,8 @@ if(USE_LV2)
+             COMMAND \"${CMAKE_COMMAND}\" -E ${COPY_ACTION} \
+             \"${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}/${PROJECT_NAME}/${LIB_PREFIX}${PROJECT_NAME}lv2gui${LIB_SUFFIX}\" \
+             \"\$ENV{DESTDIR}${LV2DIR_PROJ}/${PROJECT_NAME}lv2gui${LIB_SUFFIX}\" \
++            RESULT_VARIABLE calfResult \
+             )"
+-            RESULT_VARIABLE calfResult
+         )
+         if(NOT ${calfResult} EQUAL 0)
+             message(FATAL_ERROR "Could not create ${LV2DIR_PROJ}/${PROJECT_NAME}lv2gui${LIB_SUFFIX}")
+@@ -181,9 +181,10 @@ if(USE_LV2)
+         file(GLOB ttl_files "${LV2DIR_PROJ}/*.ttl")
+         foreach(ttl_file ${ttl_files})
+             install(
+-                CODE "execute_process(COMMAND \"${SORDI}\" -o turtle \"${ttl_file}\")"
+-                RESULT_VARIABLE result
+-                OUTPUT_VARIABLE nothing
++                CODE "execute_process(COMMAND \"${SORDI}\" -o turtle \"${ttl_file}\" \
++                RESULT_VARIABLE result \
++                OUTPUT_VARIABLE nothing \
++                )"
+                 )
+             if(NOT ${result} EQUAL 0)
+                 message(FATAL_ERROR "Sordi failed for ${ttl_file}")
diff --git a/pkgs/by-name/ca/calf/package.nix b/pkgs/by-name/ca/calf/package.nix
index d9d1134bf2db..afed5ed96594 100644
--- a/pkgs/by-name/ca/calf/package.nix
+++ b/pkgs/by-name/ca/calf/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ypSoKUeJC8EUc0a5xIYQ/7/mSQKjWLqM4h/UrDRzujs=";
   };
 
+  patches = [
+    # https://github.com/calf-studio-gear/calf/pull/414
+    ./cmake-4.5-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace CMakeLists.txt src/CMakeLists.txt \
       --replace-fail '"''${CMAKE_INSTALL_PREFIX}/''${CMAKE_INSTALL_LIBDIR}' '"''${CMAKE_INSTALL_FULL_LIBDIR}'
