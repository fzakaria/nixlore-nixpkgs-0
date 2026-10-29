From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyopengl: fix runtimeLibs
Date: Thu, 29 Oct 2026 16:50:30 +0000
Message-ID: <580590.patch.f833f3c3cf81@nixpkgs.nixlore.dev>
In-Reply-To: <580590@nixpkgs.nixlore.dev>
References: <580590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580590/commits/f833f3c3cf815fd3cf2db83683d0e8a72614b27f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopengl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index 45c51b847d29..b8c0547b3a30 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   passthru.runtimeLibs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    "/run/opengl-driver/lib"
+    "/run/opengl-driver"
     pkgs.libglvnd
     pkgs.libGLU
     pkgs.libglut
