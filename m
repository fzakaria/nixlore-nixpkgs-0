From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.comfy-angle: support darwin
Date: Thu, 24 Sep 2026 13:32:17 +0000
Message-ID: <566509.patch.491eb7c029d2@nixpkgs.nixlore.dev>
In-Reply-To: <566509@nixpkgs.nixlore.dev>
References: <566509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566509/commits/491eb7c029d261400c77205a2248b3b3b37424cb
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's macOS wheel bundles ANGLE, since macOS has no EGL. Link against
nixpkgs' angle there instead of libGL.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/comfy-angle/default.nix       | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-angle/default.nix b/pkgs/development/python-modules/comfy-angle/default.nix
index f3b8183637b3..5ded931efd39 100644
--- a/pkgs/development/python-modules/comfy-angle/default.nix
+++ b/pkgs/development/python-modules/comfy-angle/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  angle,
   buildPythonPackage,
   fetchFromGitHub,
   libGL,
@@ -20,10 +21,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-FnS2aQmPb5a3dO9m5McpO5Kfyy1aOaboc+oAtYqauQo=";
   };
 
-  postPatch = ''
-    mkdir -p comfy_angle/libs
-    ln -s ${lib.getLib libGL}/lib/{libEGL,libGLESv2}${stdenv.hostPlatform.extensions.sharedLibrary} comfy_angle/libs/
-  '';
+  # Upstream wheels bundle ANGLE on macOS; on Linux the system libGL provides EGL
+  postPatch =
+    let
+      egl = if stdenv.hostPlatform.isDarwin then angle else lib.getLib libGL;
+    in
+    ''
+      mkdir -p comfy_angle/libs
+      ln -s ${egl}/lib/{libEGL,libGLESv2}${stdenv.hostPlatform.extensions.sharedLibrary} comfy_angle/libs/
+    '';
 
   build-system = [
     setuptools
@@ -38,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     description = "Redistributable ANGLE libraries";
     homepage = "https://github.com/Comfy-Org/comfy-angle";
     license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     inherit (comfyui.meta) maintainers;
   };
 })
