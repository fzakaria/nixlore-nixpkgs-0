From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blender: more durable HIP patching
Date: Thu, 15 Oct 2026 13:22:10 +0000
Message-ID: <574457.patch.89013a025e8e@nixpkgs.nixlore.dev>
In-Reply-To: <574457@nixpkgs.nixlore.dev>
References: <574457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574457/commits/89013a025e8e8976cb861e319b4fffa346ba0f10
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This assumed that the major version of rocmPackages.clr will match the
one in the Blender src, which ideally the versions probably should
match, but we only package one ROCm version at a time, so it may not;
fortunately there is un-versioned reference in the src we can substitute
instead. The original intent was to try to leave that first in case the
user wanted to dynamically override it, but it’s fine to not have that
and instead wait for a use-case.

Also fold the two substituteInPlace into one.
---
 pkgs/by-name/bl/blender/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 5e277939f2d7..34b3b8713c62 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -165,8 +165,9 @@ stdenv'.mkDerivation (finalAttrs: {
                 '${lib.getLib brotli}/lib/libbrotlidec.dylib'
   '')
   + (lib.optionalString rocmSupport ''
-    substituteInPlace extern/hipew/src/hipew.c --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
-    substituteInPlace extern/hipew/src/hipew.c --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
+    substituteInPlace extern/hipew/src/hipew.c \
+      --replace-fail '"libamdhip64.so"' '"${rocmPackages.clr}/lib/libamdhip64.so"' \
+      --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
   '')
   + (lib.optionalString oneapiSupport ''
     substituteInPlace intern/cycles/kernel/device/oneapi/CMakeLists.txt \
