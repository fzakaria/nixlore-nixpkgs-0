From: "Stefan Lendl" <git@stfl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: add glslc to nativeBuildInputs for Vulkan components
Date: Fri, 02 Oct 2026 10:51:36 +0000
Message-ID: <569396.patch.2fd112b05b56@nixpkgs.nixlore.dev>
In-Reply-To: <569396@nixpkgs.nixlore.dev>
References: <569396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569396/commits/2fd112b05b563a09dd0661ed4b9df0788f995e79
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since FFmpeg 8.1, configure enables `spirv_compiler` only when it finds
`glslc` on PATH (`check_glslc`). Without it, configure drops every
component that depends on it, with no error:

- 8.1: the FFV1, ProRes, ProRes RAW and DPX Vulkan hwaccels, and the
  scale_vulkan, avgblur_vulkan and bwdif_vulkan filters.
- 9.0: additionally the APV Vulkan hwaccel and nearly all other Vulkan
  filters (overlay, transpose, flip, blend, xfade, nlmeans, ...).

nixpkgs passes libshaderc as a library but never puts glslc on PATH,
so every Vulkan-enabled ffmpeg >= 8.1, including ffmpeg-full and
jellyfin-ffmpeg, ships without these components. For example, Jellyfin
needs scale_vulkan for its VA-API + Vulkan HDR tone-mapping path on
AMD and otherwise falls back to OpenCL.

Add shaderc's bin output to nativeBuildInputs for Vulkan builds of
8.1 and later. FFmpeg 8.0 and earlier have no glslc check and are
unchanged.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/ffmpeg/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 15e1864e3072..987d97d26ecd 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -883,6 +883,9 @@ stdenv.mkDerivation (
     ++ optionals stdenv.hostPlatform.isx86 [ nasm ]
     # Texinfo version 7.1 introduced breaking changes, which older versions of ffmpeg do not handle.
     ++ optionals (lib.versionAtLeast version "6") [ texinfo ]
+    # FFmpeg >= 8.1 compiles some Vulkan filters' shaders with glslc at build
+    # time; without it configure silently drops e.g. scale_vulkan.
+    ++ optionals (withVulkan && lib.versionAtLeast version "8.1") [ shaderc.bin ]
     ++ optionals withCudaNVCC [ cuda_nvcc ];
 
     buildInputs =
