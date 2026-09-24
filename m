From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.comfy-aimdo: support darwin
Date: Thu, 24 Sep 2026 13:32:16 +0000
Message-ID: <566509.patch.29c166fc90eb@nixpkgs.nixlore.dev>
In-Reply-To: <566509@nixpkgs.nixlore.dev>
References: <566509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566509/commits/29c166fc90ebf372b649aebd5f55a6598ce649d3
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The native offloader only supports Linux and Windows. Upstream ships a
pure-Python wheel for other platforms, where init() reports the OS as
unsupported and ComfyUI falls back to its legacy model patcher. Skip the
native build outside Linux to match.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/comfy-aimdo/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-aimdo/default.nix b/pkgs/development/python-modules/comfy-aimdo/default.nix
index 61d590e4af10..cc3c3978b7c9 100644
--- a/pkgs/development/python-modules/comfy-aimdo/default.nix
+++ b/pkgs/development/python-modules/comfy-aimdo/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
+  stdenv,
   comfyui,
 }:
 
@@ -58,7 +59,9 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
-  preBuild = ''
+  # The native library is Linux/Windows only; on other platforms the Python
+  # module is still importable and ComfyUI falls back to its legacy offloader.
+  preBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
     ./scripts/build-linux-aimdo.sh
   '';
 
@@ -71,7 +74,7 @@ buildPythonPackage (finalAttrs: {
     description = "AI model dynamic offloader for ComfyUI";
     homepage = "https://github.com/Comfy-Org/comfy-aimdo";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     inherit (comfyui.meta) maintainers;
   };
 })
