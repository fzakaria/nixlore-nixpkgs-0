From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] video2x: fix build with ncnn >= 20250916
Date: Fri, 02 Oct 2026 05:42:08 +0000
Message-ID: <569305.patch.2dc61018ee0f@nixpkgs.nixlore.dev>
In-Reply-To: <569305@nixpkgs.nixlore.dev>
References: <569305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569305/commits/2dc61018ee0feb6563b65806f05858de801c3240
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ncnn 20250916 removed Option::use_shader_pack8, which the bundled
librife_ncnn_vulkan still uses. Apply the upstream fix.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/vi/video2x/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
index 15553dde300c..8312244addfa 100644
--- a/pkgs/by-name/vi/video2x/package.nix
+++ b/pkgs/by-name/vi/video2x/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   versionCheckHook,
   nix-update-script,
@@ -42,6 +43,19 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # ncnn 20250916 removed Option::use_shader_pack8; drop RIFE's pack8 warp shader.
+    # Remove when the librife_ncnn_vulkan submodule includes this commit.
+    (fetchpatch {
+      name = "librife-ncnn-vulkan-remove-pack8.patch";
+      url = "https://github.com/k4yt3x/librife-ncnn-vulkan/commit/f1de3a97c49e1bed4a625aa8eef92586a4871e74.patch";
+      stripLen = 1;
+      extraPrefix = "third_party/librife_ncnn_vulkan/";
+      excludes = [ "third_party/librife_ncnn_vulkan/src/ncnn" ];
+      hash = "sha256-vqhi7vEhHDjz/vT4bTRMQiKIIhAI1ZhPsxnpWUcbIFQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace src/fsutils.cpp \
       --replace-fail '/usr/share/video2x' '${placeholder "out"}/share/video2x'
