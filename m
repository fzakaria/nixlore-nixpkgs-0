From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piper-tts: fix espeakbridge cmake output name
Date: Sun, 21 Sep 2025 16:52:03 +0000
Message-ID: <445010.patch.678d5439a0c1@nixpkgs.nixlore.dev>
In-Reply-To: <445010@nixpkgs.nixlore.dev>
References: <445010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445010/commits/678d5439a0c165ca5ac7fad9e7f38c2be23fbceb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #445002
---
 pkgs/by-name/pi/piper-tts/cmake-system-libs.patch | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch b/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
index e7c8adc75c40..3d282e66b264 100644
--- a/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
+++ b/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 2db7493..c8464ff 100644
+index 2db7493..675c64b 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -4,93 +4,129 @@
+@@ -4,93 +4,133 @@
  cmake_minimum_required(VERSION 3.26)
  project(piper LANGUAGES C CXX)
  
@@ -80,9 +80,6 @@ index 2db7493..c8464ff 100644
 -    target_compile_definitions(espeakbridge PRIVATE LIBESPEAK_NG_EXPORT)
  
 -    # Fix .dll suffix
--    set_target_properties(espeakbridge PROPERTIES
--        PREFIX ""
--        SUFFIX ".pyd"
 +if (ESPEAKNG_FOUND)
 +    message(STATUS "Found system espeak-ng via pkg-config")
 +
@@ -95,6 +92,11 @@ index 2db7493..c8464ff 100644
 +    target_link_libraries(espeakbridge PRIVATE
 +        ${ESPEAKNG_LIBRARIES}
 +        ${UCD_STATIC_LIB}
++    )
++
+     set_target_properties(espeakbridge PROPERTIES
+         PREFIX ""
+-        SUFFIX ".pyd"
      )
 +
 +    install(TARGETS espeakbridge
