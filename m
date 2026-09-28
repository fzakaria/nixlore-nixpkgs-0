From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xpraWithNvenc: fix build
Date: Mon, 28 Sep 2026 14:41:11 +0000
Message-ID: <567893.patch.e661767693ec@nixpkgs.nixlore.dev>
In-Reply-To: <567893@nixpkgs.nixlore.dev>
References: <567893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567893/commits/e661767693ec294e891de8b18b43356a74e3bb40
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xp/xpra/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 007882710ac1..a90fe6189905 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -24,7 +24,7 @@
   libwebp,
   systemd,
   lz4,
-  nv-codec-headers-10,
+  nv-codec-headers-13,
   nvidia_x11 ? null,
   pam,
   pandoc,
@@ -56,7 +56,6 @@
   libxkbfile,
   xorg-server,
   xxhash,
-  clang,
   withHtml ? true,
   xpra-html5,
   udevCheckHook,
@@ -90,7 +89,7 @@ let
       }
       ''
         mkdir -p $out/include $out/lib/pkgconfig
-        cp ${nv-codec-headers-10}/include/ffnvcodec/nvEncodeAPI.h $out/include
+        cp ${nv-codec-headers-13}/include/ffnvcodec/nvEncodeAPI.h $out/include
         substituteAll ${./nvenc.pc} $out/lib/pkgconfig/nvenc.pc
       '';
 
@@ -134,7 +133,6 @@ effectiveBuildPythonApplication rec {
   };
 
   nativeBuildInputs = [
-    clang
     cython
     gobject-introspection
     pkg-config
