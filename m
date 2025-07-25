From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvfb: make dri-pkgconfig-stub conditional
Date: Fri, 25 Jul 2025 11:33:41 +0000
Message-ID: <428291.patch.b136ecef7d08@nixpkgs.nixlore.dev>
In-Reply-To: <428291@nixpkgs.nixlore.dev>
References: <428291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428291/commits/b136ecef7d0809c50ab833a69b494b76410d245f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was breaking e.g. inkscape eval on darwin.
---
 pkgs/servers/x11/xorg/overrides.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 89c24b596ab5..2ce578162f2c 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -1169,17 +1169,19 @@ self: super:
       "--without-dtrace"
     ];
 
-    buildInputs = old.buildInputs ++ [
-      dri-pkgconfig-stub
-      libdrm
-      libGL
-      mesa-gl-headers
-      xorg.pixman
-      xorg.libXfont2
-      xorg.xtrans
-      xorg.libxcvt
-      xorg.libxshmfence
-    ];
+    buildInputs =
+      old.buildInputs
+      ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform dri-pkgconfig-stub) dri-pkgconfig-stub
+      ++ [
+        libdrm
+        libGL
+        mesa-gl-headers
+        xorg.pixman
+        xorg.libXfont2
+        xorg.xtrans
+        xorg.libxcvt
+        xorg.libxshmfence
+      ];
   });
 
   twm = super.twm.overrideAttrs (attrs: {
