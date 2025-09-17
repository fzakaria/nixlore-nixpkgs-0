From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] dxvk_2: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:23 +0000
Message-ID: <443874.patch.6e25b744e8d5@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/6e25b744e8d57bafe13c3f0acbc7ef641509a505
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxvk_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk_2/package.nix b/pkgs/by-name/dx/dxvk_2/package.nix
index e9aed076d0ac..30d2f5c23a28 100644
--- a/pkgs/by-name/dx/dxvk_2/package.nix
+++ b/pkgs/by-name/dx/dxvk_2/package.nix
@@ -7,7 +7,7 @@
   meson,
   ninja,
   pkg-config,
-  windows,
+  windowsPackages,
   spirv-headers,
   vulkan-headers,
   SDL2,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals sdl2Support [ SDL2 ]
   ++ lib.optionals glfwSupport [ glfw ]
-  ++ lib.optionals hostPlatform.isWindows [ windows.pthreads ];
+  ++ lib.optionals hostPlatform.isWindows [ windowsPackages.pthreads ];
 
   # Build with the Vulkan SDK in nixpkgs.
   preConfigure = ''
