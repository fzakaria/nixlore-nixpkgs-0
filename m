From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulkan-cts: 1.4.3.3 -> 1.4.4.1
Date: Fri, 07 Nov 2025 11:40:39 +0000
Message-ID: <459433.patch.37b080883f76@nixpkgs.nixlore.dev>
In-Reply-To: <459433@nixpkgs.nixlore.dev>
References: <459433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459433/commits/37b080883f76d6bb0ed76da78d57099467dcfb2b
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/KhronosGroup/VK-GL-CTS/releases/tag/vulkan-cts-1.4.4.1
---
 pkgs/by-name/vu/vulkan-cts/package.nix | 10 ++------
 pkgs/by-name/vu/vulkan-cts/sources.nix | 34 ++++++++++----------------
 2 files changed, 15 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-cts/package.nix b/pkgs/by-name/vu/vulkan-cts/package.nix
index 6d9d7b5615d1..ddd943744dd4 100644
--- a/pkgs/by-name/vu/vulkan-cts/package.nix
+++ b/pkgs/by-name/vu/vulkan-cts/package.nix
@@ -45,13 +45,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-cts";
-  version = "1.4.3.3";
+  version = "1.4.4.1";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "VK-GL-CTS";
     rev = "vulkan-cts-${finalAttrs.version}";
-    hash = "sha256-bhbk2ayY4syyUXJcYesRlVFArAVhivTjELvM8uuNzEQ=";
+    hash = "sha256-Kf5IzSrd4fI77rgnjejy9UcnopxMsqqtce172UfpNNc=";
   };
 
   prePatch = ''
@@ -61,12 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${sources.prePatch}
 
-    substituteInPlace external/vulkan-validationlayers/CMakeLists.txt \
-      --replace-fail 'UPDATE_DEPS ON' 'UPDATE_DEPS OFF'
-
-    substituteInPlace external/vulkan-video-samples/src/cmake/FindVulkanSDK.cmake \
-      --replace-fail 'GIT_TAG main' 'GIT_TAG main FIND_PACKAGE_ARGS NAMES VulkanHeaders'
-
     chmod u+w -R external
   '';
 
diff --git a/pkgs/by-name/vu/vulkan-cts/sources.nix b/pkgs/by-name/vu/vulkan-cts/sources.nix
index 3f2dff809042..a10cf8aeaa16 100644
--- a/pkgs/by-name/vu/vulkan-cts/sources.nix
+++ b/pkgs/by-name/vu/vulkan-cts/sources.nix
@@ -11,8 +11,8 @@ rec {
   glslang = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = "963588074b26326ff0426c8953c1235213309bdb";
-    hash = "sha256-HLmTUILBohdM99H8UTyuzo1rTVKONkfCpniVWcvE2W8=";
+    rev = "38f6708b6b6f213010c51ffa8f577a7751e12ce7";
+    hash = "sha256-HeH7j7IsjeP2vFPhX9cKzZ2O54eIGSCoSnPT4pumA00=";
   };
 
   jsoncpp = fetchFromGitHub {
@@ -22,25 +22,18 @@ rec {
     hash = "sha256-m0tz8w8HbtDitx3Qkn3Rxj/XhASiJVkThdeBxIwv3WI=";
   };
 
-  nvidia-video-samples = fetchFromGitHub {
-    owner = "Igalia";
-    repo = "vk_video_samples";
-    rev = "45fe88b456c683120138f052ea81f0a958ff3ec4";
-    hash = "sha256-U5IoiRKXsdletVlnHVz8rgMEwDOZFAuld5Bzs0rvcR4=";
-  };
-
   spirv-headers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "6d0784e9f1ab92c17eeea94821b2465c14a52be9";
-    hash = "sha256-zAkAK3Dry7YM2xVs1Uwah2cwe8c8WJERLnsxghaMRiM=";
+    rev = "97e96f9e9defeb4bba3cfbd034dec516671dd7a3";
+    hash = "sha256-/OT6//yu8VmQMXs3DSgwEx2lMDTPlUuXJDjboNdLjrI=";
   };
 
   spirv-tools = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "f06e0f3d2e5acfe4b14e714e4103dd1ccdb237e5";
-    hash = "sha256-1t27QeNqGlevMC3BtN70rnPFgUcX/a811+UaUpMWe+o=";
+    rev = "b8b90dba56eb8c75050a712188d662fd51c953df";
+    hash = "sha256-BHWDFrR30Wscqj00QGQ7nsLoI0o5hlp8KDQskvEEAyE=";
   };
 
   video_generator = fetchFromGitHub {
@@ -53,31 +46,30 @@ rec {
   vulkan-docs = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Docs";
-    rev = "112aee75d162412a4623e7d22a3de52e0233cbf5";
-    hash = "sha256-6aeaQyNhI30Zr7ZrT7bgSWau24ADSrHnKyyhTjd4ELQ=";
+    rev = "9c6d565f72ba6929c239c3e20f90b6375acad3bd";
+    hash = "sha256-wcxaYTpIh4nA3lne4x98rcTQ5cEH9DUPhKb2MESbH/8=";
   };
 
   vulkan-validationlayers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-ValidationLayers";
-    rev = "6ae58a2b17b2bcebdc5377995007391b85ffa10f";
-    hash = "sha256-1Swwe7TsHinOXF1eNAdkDRzujTD/BK4HLxOVzd1tDQ8=";
+    rev = "68e4cdd8269c2af39aa16793c9089d1893eae972";
+    hash = "sha256-CQk7aTJaAkCTlDXfhfsgqVWRPxyfXiJsqyLJALqCfEA=";
   };
 
   vulkan-video-samples = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Video-Samples";
-    rev = "a22e0084e6f38a16dc0dcebb4c19a14651a6665b";
-    hash = "sha256-LXCyFS/hRN4l+z5jNwT9G3MQ05tK+xqgz8uY8qje4jw=";
+    rev = "v0.3.4";
+    hash = "sha256-cKu4rvdJUC2+PFeF4twjUEuXaWscaLNwlWbTtjco8/I=";
   };
 
   prePatch = ''
-    mkdir -p external/amber external/glslang external/jsoncpp external/nvidia-video-samples external/spirv-headers external/spirv-tools external/video_generator external/vulkan-docs external/vulkan-validationlayers external/vulkan-video-samples
+    mkdir -p external/amber external/glslang external/jsoncpp external/spirv-headers external/spirv-tools external/video_generator external/vulkan-docs external/vulkan-validationlayers external/vulkan-video-samples
 
     cp -r ${amber} external/amber/src
     cp -r ${glslang} external/glslang/src
     cp -r ${jsoncpp} external/jsoncpp/src
-    cp -r ${nvidia-video-samples} external/nvidia-video-samples/src
     cp -r ${spirv-headers} external/spirv-headers/src
     cp -r ${spirv-tools} external/spirv-tools/src
     cp -r ${video_generator} external/video_generator/src
