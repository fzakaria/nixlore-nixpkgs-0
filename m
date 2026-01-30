From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dxvk_2: 2.6.1 -> 2.7.1
Date: Fri, 30 Jan 2026 05:34:22 +0000
Message-ID: <485234.patch.5b7d5973818a@nixpkgs.nixlore.dev>
In-Reply-To: <485234@nixpkgs.nixlore.dev>
References: <485234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485234/commits/5b7d5973818a713a32e213ba1da012eeaee1b442
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxvk_2/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk_2/package.nix b/pkgs/by-name/dx/dxvk_2/package.nix
index e9aed076d0ac..fd51ea45dc84 100644
--- a/pkgs/by-name/dx/dxvk_2/package.nix
+++ b/pkgs/by-name/dx/dxvk_2/package.nix
@@ -11,6 +11,7 @@
   spirv-headers,
   vulkan-headers,
   SDL2,
+  sdl3,
   glfw,
   gitUpdater,
   sdl2Support ? (!stdenv.hostPlatform.isWindows),
@@ -37,13 +38,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dxvk";
-  version = "2.6.1";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "doitsujin";
     repo = "dxvk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-edu9JQAKu8yUZLh+37RB1s1A3+s8xeUYQ5Oibdes9ZI=";
+    hash = "sha256-c4QlFCUH5SdXT4J3jTGQBAgFXFD8waTjvLUePLAdpFs=";
     fetchSubmodules = true; # Needed for the DirectX headers and libdisplay-info
   };
 
@@ -75,7 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     spirv-headers
     vulkan-headers
   ]
-  ++ lib.optionals sdl2Support [ SDL2 ]
+  ++ lib.optionals sdl2Support [
+    SDL2
+    sdl3
+  ]
   ++ lib.optionals glfwSupport [ glfw ]
   ++ lib.optionals hostPlatform.isWindows [ windows.pthreads ];
 
