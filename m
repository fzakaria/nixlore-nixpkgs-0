From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] cmake: undo `fixCmakeFiles` SunPro changes
Date: Thu, 11 Sep 2025 19:52:18 +0000
Message-ID: <442167.patch.126b5567cff4@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/126b5567cff4602132f8aaa7128fb00d5cf37aac
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will make the behaviour more correct? For people using
the SunPro compiler with Nixpkgs? A thing that will definitely happen?
---
 .../cm/cmake/remove-impure-search-paths.patch       | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
index 1420299da17c..ceaca76ca57d 100644
--- a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
+++ b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
@@ -146,19 +146,6 @@ index ac5da58490..aeb012b113 100644
        CACHE PATH "Install path prefix, prepended onto install directories.")
    else()
      GetDefaultWindowsPrefixBase(CMAKE_GENERIC_PROGRAM_FILES)
-diff --git a/Modules/CMakeParseImplicitIncludeInfo.cmake b/Modules/CMakeParseImplicitIncludeInfo.cmake
-index a6d1335b36..1fad6be4e7 100644
---- a/Modules/CMakeParseImplicitIncludeInfo.cmake
-+++ b/Modules/CMakeParseImplicitIncludeInfo.cmake
-@@ -83,7 +83,7 @@
-     if(rv)
-       if (lang STREQUAL "C" OR lang STREQUAL "CXX")
-         # /usr/include appears to be hardwired in
--        list(APPEND rv "/usr/include")
-+        list(APPEND rv "/var/empty/include")
-       endif()
-       string(APPEND log "  got implicit includes via sunpro parser!\n")
-     else()
 diff --git a/Modules/CPackIFW.cmake b/Modules/CPackIFW.cmake
 index 2a2f478fd7..b922af83db 100644
 --- a/Modules/CPackIFW.cmake
