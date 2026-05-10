From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] playwright: remove hardcoded mesa dependency
Date: Sun, 10 May 2026 07:46:00 +0000
Message-ID: <518611.patch.e264b7c63a6c@nixpkgs.nixlore.dev>
In-Reply-To: <518611@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611/commits/e264b7c63a6c843a6b1beaa419f462dcd1be9374
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things that rely on this should use llvmpipeHook instead.
---
 pkgs/development/web/playwright/webkit.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
index 5100bdfc2e02..250c815a24b0 100644
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -41,7 +41,6 @@
   libxkbcommon,
   libxml2_13,
   libxslt,
-  mesa,
   libgbm,
   sqlite,
   systemdLibs,
@@ -187,16 +186,7 @@ let
 
       wrapProgram $out/minibrowser-wpe/bin/MiniBrowser \
         --prefix GIO_EXTRA_MODULES ":" "${glib-networking}/lib/gio/modules/" \
-        --prefix LD_LIBRARY_PATH ":" $out/minibrowser-wpe/lib \
-        --run '
-          # Use Mesa as EGL vendor fallback when no system EGL vendor is configured.
-          # libglvnd discovers vendors via JSON files https://github.com/NVIDIA/libglvnd/blob/master/src/EGL/icd_enumeration.md
-          if [ -z "$__EGL_VENDOR_LIBRARY_DIRS" ] && [ -z "$__EGL_VENDOR_LIBRARY_FILENAMES" ] && \
-             ! [ -d /usr/share/glvnd/egl_vendor.d ] && ! [ -d /etc/glvnd/egl_vendor.d ] && \
-             ! [ -d /run/opengl-driver/share/glvnd/egl_vendor.d ]; then
-            export __EGL_VENDOR_LIBRARY_FILENAMES="${mesa}/share/glvnd/egl_vendor.d/50_mesa.json"
-          fi
-        '
+        --prefix LD_LIBRARY_PATH ":" $out/minibrowser-wpe/lib
     '';
   };
   webkit-darwin = fetchzip {
