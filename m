From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] llama-cpp: require newer apple sdk for Metal
Date: Thu, 11 Sep 2025 22:34:37 +0000
Message-ID: <442216.patch.070eb31c8c89@nixpkgs.nixlore.dev>
In-Reply-To: <442216@nixpkgs.nixlore.dev>
References: <442216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442216/commits/070eb31c8c899bcceacc2c45fe66a526ebc39551
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest update [1] pulled code that relies on MTLBuffer `gpuaddress`
property that was added in macOS 13.0+ [2]. Build failed with:

error: property 'gpuAddress' not found on object of type 'id<MTLBuffer>'

[1] https://github.com/NixOS/nixpkgs/pull/438529
[2] https://developer.apple.com/documentation/metal/mtlbuffer/gpuaddress
---
 pkgs/by-name/ll/llama-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 9f9af59cc7de..376ec300c826 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -30,6 +30,7 @@
   metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && !openclSupport,
   vulkanSupport ? false,
   rpcSupport ? false,
+  apple-sdk_14,
   curl,
   shaderc,
   vulkan-headers,
@@ -119,6 +120,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ++ optionals rocmSupport rocmBuildInputs
     ++ optionals blasSupport [ blas ]
     ++ optionals vulkanSupport vulkanBuildInputs
+    ++ optionals metalSupport [ apple-sdk_14 ]
     ++ [ curl ];
 
   preConfigure = ''
