From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 19 Aug 2025 21:48:25 +0000
Message-ID: <433252.c3202349769@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3202349769
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should fix the root cause of compilation error on darwin platform when USE_VTK=ON, not just disabling the whole Draw module. Draw module is enabled by default and homebrew does not disable it, though homebrew's recipe does 
not include vtk dependency.

This patch based on VTK_USE_X can apply to occt-7.8.1 should work (however can not apply to occt-git)
```
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 86905287dc..19214e8f2d 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -623,6 +623,10 @@ if (USE_VTK)
   add_definitions (-DHAVE_VTK)
   set (OCCT_VTK_USED_TARGETS "" CACHE INTERNAL "" FORCE)
   OCCT_INCLUDE_CMAKE_FILE ("adm/cmake/vtk")
+  if (DEFINED VTK_USE_X AND NOT VTK_USE_X)
+      message (STATUS "Info: TKIVtkDraw toolkits excluded due to VTK has no glx support")
+      list (REMOVE_ITEM BUILD_TOOLKITS TKIVtkDraw)
+  endif()
 else()
   OCCT_CHECK_AND_UNSET_GROUP ("3RDPARTY_VTK")
```
