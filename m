From: "ShaddyDC" <piorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blender: fix build with openusd 26.11
Date: Sat, 07 Nov 2026 12:07:55 +0000
Message-ID: <584455.patch.09fc7c1c8596@nixpkgs.nixlore.dev>
In-Reply-To: <584455@nixpkgs.nixlore.dev>
References: <584455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584455/commits/09fc7c1c8596a1b61525afd79247ea7b858192b8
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
 pkgs/by-name/bl/blender/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index b4ee49c517aa..4eb119d14c9c 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -158,7 +158,12 @@ stdenv'.mkDerivation (finalAttrs: {
       substituteInPlace extern/hipew/src/hipew.c --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
       substituteInPlace extern/hipew/src/hipew.c --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
       substituteInPlace extern/hipew/src/hiprtew.cc --replace-fail '"/opt/rocm/lib/libhiprt64.so"' '"${rocmPackages.hiprt}/lib/libhiprt64.so"'
-    '');
+    '')
+    + ''
+      # GlfDrawTarget was removed in OpenUSD 26.11; the include is unused
+      substituteInPlace source/blender/render/hydra/viewport_engine.cc \
+        --replace-fail '#include <pxr/imaging/glf/drawTarget.h>' '#include <pxr/base/gf/vec4i.h>'
+    '';
 
   env.NIX_CFLAGS_COMPILE = "-I${python3}/include/${python3.libPrefix}";
 
