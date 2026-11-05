From: "ShaddyDC" <piorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blender: fix build with openusd 26.11
Date: Thu, 05 Nov 2026 19:44:33 +0000
Message-ID: <583758.patch.c738064f0197@nixpkgs.nixlore.dev>
In-Reply-To: <583758@nixpkgs.nixlore.dev>
References: <583758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583758/commits/c738064f019751e9041b96cd9cbb3414514874d0
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenUSD 26.11 removed GlfDrawTarget and its header. Blender's Hydra
viewport engine includes pxr/imaging/glf/drawTarget.h but uses nothing
from it, so replace the include with the GfVec4i header it actually
needs.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bl/blender/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 64e8d02e2265..f14f067a33d7 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -151,6 +151,10 @@ stdenv'.mkDerivation (finalAttrs: {
       --replace-fail \
         'static const char *static_libs_path = PREFIX "/" BLENDER_INSTALL_LIBDIR;' \
         'static const char *static_libs_path = BLENDER_INSTALL_LIBDIR;'
+
+    # GlfDrawTarget was removed in OpenUSD 26.11; the include is unused
+    substituteInPlace source/blender/render/hydra/viewport_engine.cc \
+      --replace-fail '#include <pxr/imaging/glf/drawTarget.h>' '#include <pxr/base/gf/vec4i.h>'
   ''
   + (lib.optionalString stdenv.hostPlatform.isDarwin ''
     : > build_files/cmake/platform/platform_apple_xcode.cmake
