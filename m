From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulkan-loader: enable strictDeps, structuredAttrs, use tag
Date: Mon, 16 Nov 2026 16:28:56 +0000
Message-ID: <589085.patch.d89bc5905483@nixpkgs.nixlore.dev>
In-Reply-To: <589085@nixpkgs.nixlore.dev>
References: <589085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589085/commits/d89bc5905483ed0d0fba7b6dad04124f754a8abd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-loader/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index a6dff86e3b90..4a914b6c8847 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Loader";
-    rev = "vulkan-sdk-${finalAttrs.version}";
+    tag = "vulkan-sdk-${finalAttrs.version}";
     hash = "sha256-hm+e1rynOMa9uBGSzmxaYgzR32ZhWV9VC2q961UoCKo=";
   };
 
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DCMAKE_INSTALL_INCLUDEDIR=${vulkan-headers}/include"
     (lib.cmakeBool "BUILD_WSI_XCB_SUPPORT" enableX11)
@@ -73,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "LunarG Vulkan loader";
     homepage = "https://www.lunarg.com";
