From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virglrenderer: set vulkan-dload to false; fixes venus
Date: Mon, 01 Jun 2026 18:39:12 +0000
Message-ID: <526823.patch.09bd6f998250@nixpkgs.nixlore.dev>
In-Reply-To: <526823@nixpkgs.nixlore.dev>
References: <526823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526823/commits/09bd6f9982506581bdf0eed0f502e6c411c3b22a
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virglrenderer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index 7e804b13d16e..8d06840fb8ae 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     (lib.mesonBool "video" vaapiSupport)
     (lib.mesonBool "venus" vulkanSupport)
+    (lib.mesonBool "vulkan-dload" false)
     (lib.mesonOption "drm-renderers" (
       lib.optionalString nativeContextSupport (
         lib.concatStringsSep "," (
