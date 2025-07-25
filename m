From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gtk4: make `x11Support` actually disable X11 dependencies
Date: Fri, 25 Jul 2025 18:59:11 +0000
Message-ID: <428426.patch.d6d910aeecd7@nixpkgs.nixlore.dev>
In-Reply-To: <428426@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426/commits/d6d910aeecd7d2315956d2df4fdb4b5ea45c7689
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/4.x.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index a9217ba92d14..4f1ce75a1ac1 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -116,24 +116,24 @@ stdenv.mkDerivation (finalAttrs: {
   ++ finalAttrs.setupHooks;
 
   buildInputs = [
-    libxkbcommon
     libpng
     libtiff
     libjpeg
     (libepoxy.override { inherit x11Support; })
     isocodes
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
+    fribidi
+    harfbuzz
   ]
   ++ lib.optionals vulkanSupport [
     vulkan-headers
     libdrm
   ]
-  ++ [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    fribidi
-    harfbuzz
+  ++ lib.optionals (x11Support || waylandSupport) [
+    libxkbcommon
   ]
-  ++ (with xorg; [
+  ++ lib.optionals x11Support (with xorg; [
     libICE
     libSM
     libXcursor
