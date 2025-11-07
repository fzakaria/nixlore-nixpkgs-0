From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulkan-cts: 1.4.4.1 -> 1.4.5.0
Date: Fri, 07 Nov 2025 11:40:40 +0000
Message-ID: <459433.patch.2300b1ba5ad5@nixpkgs.nixlore.dev>
In-Reply-To: <459433@nixpkgs.nixlore.dev>
References: <459433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459433/commits/2300b1ba5ad5ff6159ca2707468cd2cf5f490b63
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/KhronosGroup/VK-GL-CTS/releases/tag/vulkan-cts-1.4.5.0
---
 pkgs/by-name/vu/vulkan-cts/package.nix | 13 ++++++++++--
 pkgs/by-name/vu/vulkan-cts/sources.nix | 28 +++++++++++++-------------
 2 files changed, 25 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-cts/package.nix b/pkgs/by-name/vu/vulkan-cts/package.nix
index ddd943744dd4..74946c4efdaf 100644
--- a/pkgs/by-name/vu/vulkan-cts/package.nix
+++ b/pkgs/by-name/vu/vulkan-cts/package.nix
@@ -42,16 +42,24 @@ let
   # The revisions are extracted from https://github.com/KhronosGroup/VK-GL-CTS/blob/main/external/fetch_sources.py#L290
   # with the vk-cts-sources.py script.
   sources = import ./sources.nix { inherit fetchurl fetchFromGitHub; };
+
+  # Use pinned version from vulkan-video-samples
+  shaderc-src = fetchFromGitHub {
+    owner = "google";
+    repo = "shaderc";
+    tag = "v2024.4";
+    hash = "sha256-DIpgHiYAZlCIQ/uCZ3qSucPUZ1j3tKg0VgZVun+1UnI=";
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-cts";
-  version = "1.4.4.1";
+  version = "1.4.5.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "VK-GL-CTS";
     rev = "vulkan-cts-${finalAttrs.version}";
-    hash = "sha256-Kf5IzSrd4fI77rgnjejy9UcnopxMsqqtce172UfpNNc=";
+    hash = "sha256-cbXSelRPCCH52xczWaxqftbimHe4PyIKZqySQSFTHos=";
   };
 
   prePatch = ''
@@ -105,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DGLSLANG_INSTALL_DIR=${glslang}"
     "-DSPIRV_HEADERS_INSTALL_DIR=${spirv-headers}"
     "-DSELECTED_BUILD_TARGETS=deqp-vk"
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SHADERC" "${shaderc-src}")
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/vu/vulkan-cts/sources.nix b/pkgs/by-name/vu/vulkan-cts/sources.nix
index a10cf8aeaa16..1e4a7dc13e3b 100644
--- a/pkgs/by-name/vu/vulkan-cts/sources.nix
+++ b/pkgs/by-name/vu/vulkan-cts/sources.nix
@@ -4,15 +4,15 @@ rec {
   amber = fetchFromGitHub {
     owner = "google";
     repo = "amber";
-    rev = "57ba1ca211b6f4890c013dcf42cb16069ae916dd";
-    hash = "sha256-mV9Eb+4rWDLAYCwyhAY42uuc8WqWwoOvT/Q8ov/2ISA=";
+    rev = "9482448393f3f1f75067cc6ba8ad77fda48691c6";
+    hash = "sha256-NiJkSvmo/AvtDCJtbWzIvaDy1DqhUvASxznosM2XS3M=";
   };
 
   glslang = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = "38f6708b6b6f213010c51ffa8f577a7751e12ce7";
-    hash = "sha256-HeH7j7IsjeP2vFPhX9cKzZ2O54eIGSCoSnPT4pumA00=";
+    rev = "7a47e2531cb334982b2a2dd8513dca0a3de4373d";
+    hash = "sha256-BXfe5SgjPy5a+FJh4KIe5kwvKVBvo773OfIZpOsDBLo=";
   };
 
   jsoncpp = fetchFromGitHub {
@@ -25,15 +25,15 @@ rec {
   spirv-headers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "97e96f9e9defeb4bba3cfbd034dec516671dd7a3";
-    hash = "sha256-/OT6//yu8VmQMXs3DSgwEx2lMDTPlUuXJDjboNdLjrI=";
+    rev = "b824a462d4256d720bebb40e78b9eb8f78bbb305";
+    hash = "sha256-HjJjMuqTrYv5LUOWcexzPHb8nhOT4duooDAhDsd44Zo=";
   };
 
   spirv-tools = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "b8b90dba56eb8c75050a712188d662fd51c953df";
-    hash = "sha256-BHWDFrR30Wscqj00QGQ7nsLoI0o5hlp8KDQskvEEAyE=";
+    rev = "8a67272ca6c266b21dd0a9548471756a237ebbef";
+    hash = "sha256-VLiIcVNlE7GhquAsEhPLYuBSNOAvhGIjR4zJ1QlPqvI=";
   };
 
   video_generator = fetchFromGitHub {
@@ -46,22 +46,22 @@ rec {
   vulkan-docs = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Docs";
-    rev = "9c6d565f72ba6929c239c3e20f90b6375acad3bd";
-    hash = "sha256-wcxaYTpIh4nA3lne4x98rcTQ5cEH9DUPhKb2MESbH/8=";
+    rev = "60a4ad187cf3be4ede658f0fae7dd392192a314b";
+    hash = "sha256-x/ijivXfzDRP6eCWF4rkL6MBiiIITh8vzcTuXQwbHlE=";
   };
 
   vulkan-validationlayers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-ValidationLayers";
-    rev = "68e4cdd8269c2af39aa16793c9089d1893eae972";
-    hash = "sha256-CQk7aTJaAkCTlDXfhfsgqVWRPxyfXiJsqyLJALqCfEA=";
+    rev = "0a11cf1257471c22b9e7d620ab48057fb2f53cf9";
+    hash = "sha256-Qhi+xjFpuL/bQcHqmY8vSZXVf8xuJbrF+0QfgL3120k=";
   };
 
   vulkan-video-samples = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Video-Samples";
-    rev = "v0.3.4";
-    hash = "sha256-cKu4rvdJUC2+PFeF4twjUEuXaWscaLNwlWbTtjco8/I=";
+    rev = "v0.3.7";
+    hash = "sha256-vNdRAx4kgPHxhHB0bUUsvi6yJhNcm/H5pU24tkVshuM=";
   };
 
   prePatch = ''
