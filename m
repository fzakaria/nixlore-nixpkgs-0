From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] cmake: adjust patched `FindDCMTK.cmake` logic
Date: Thu, 11 Sep 2025 19:52:26 +0000
Message-ID: <442167.patch.ec7612c6c39c@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/ec7612c6c39cff15fa8d21f458defe91a5ce69c1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea what this thing even is, frankly.
---
 .../cm/cmake/remove-impure-search-paths.patch | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
index 36d512efbb25..4edd8de11eeb 100644
--- a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
+++ b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
@@ -303,17 +303,24 @@ index 64600c6c64..cea48852ac 100644
      endif()
    endif()
 diff --git a/Modules/FindDCMTK.cmake b/Modules/FindDCMTK.cmake
-index 4e0ff47f52..c7ef2a89e0 100644
+index 4e0ff47f52..6db26cb855 100644
 --- a/Modules/FindDCMTK.cmake
 +++ b/Modules/FindDCMTK.cmake
-@@ -93,7 +93,7 @@
- # It also overwrite the value of DCMTK_DIR after this one has been
- # set by a successful discovery of DCMTK by the unpatched FindDCMTK.cmake module
- # distributed with CMake (as of 0167cea)
+@@ -88,14 +88,7 @@
+ 
+ set(_dcmtk_dir_description "The directory of DCMTK build or install tree.")
+ 
+-# Ensure that DCMTK_DIR is set to a reasonable default value
+-# so that DCMTK libraries can be found on a standard Unix distribution.
+-# It also overwrite the value of DCMTK_DIR after this one has been
+-# set by a successful discovery of DCMTK by the unpatched FindDCMTK.cmake module
+-# distributed with CMake (as of 0167cea)
 -if(NOT DCMTK_DIR OR DCMTK_DIR STREQUAL "/usr/include/dcmtk")
-+if(NOT DCMTK_DIR OR DCMTK_DIR STREQUAL "/var/empty/include/dcmtk")
-   set(DCMTK_DIR "/usr" CACHE PATH ${_dcmtk_dir_description} FORCE)
- endif()
+-  set(DCMTK_DIR "/usr" CACHE PATH ${_dcmtk_dir_description} FORCE)
+-endif()
++set(DCMTK_DIR CACHE PATH ${_dcmtk_dir_description})
+ 
+ set(_SAVED_DCMTK_DIR ${DCMTK_DIR})
  
 diff --git a/Modules/FindDart.cmake b/Modules/FindDart.cmake
 index 96cce45590..9676e3a4e1 100644
