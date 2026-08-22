From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpupad: add nix-update-script
Date: Sat, 22 Aug 2026 10:24:48 +0000
Message-ID: <555353.patch.1c72586ed198@nixpkgs.nixlore.dev>
In-Reply-To: <555353@nixpkgs.nixlore.dev>
References: <555353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555353/commits/1c72586ed198c8cfb9eeaea62af60e8760c16164
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpupad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gp/gpupad/package.nix b/pkgs/by-name/gp/gpupad/package.nix
index 9efdcebf43c2..4978b4412c1a 100644
--- a/pkgs/by-name/gp/gpupad/package.nix
+++ b/pkgs/by-name/gp/gpupad/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
 
   glslang,
   imath,
@@ -46,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-memory-allocator
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Flexible GLSL and HLSL shader editor and IDE";
     homepage = "https://github.com/houmain/gpupad";
