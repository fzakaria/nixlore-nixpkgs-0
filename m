From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: use system wlroots_0_20
Date: Mon, 07 Dec 2026 21:52:17 +0000
Message-ID: <598967.patch.78b8a45eb44d@nixpkgs.nixlore.dev>
In-Reply-To: <598967@nixpkgs.nixlore.dev>
References: <598967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598967/commits/78b8a45eb44d26f092fbb1f3d173bd8f17a3c774
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/ga/gamescope/package.nix | 57 +++++++++++++--------------
 1 file changed, 28 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 537a5070abc2..215899e7c695 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -42,7 +42,8 @@
   glslang,
   hwdata,
   stb,
-  wlroots_0_19,
+  libdisplay-info,
+  wlroots_0_20,
   libdecor,
   lcms,
   lib,
@@ -157,34 +158,32 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-loader
     catch2_3
   ]
-  ++ lib.optionals enableExecutable (
-    wlroots_0_19.buildInputs
-    ++ [
-      # gamescope uses a custom wlroots branch
-      libxcomposite
-      libxcursor
-      libxdamage
-      libxext
-      libxi
-      libxmu
-      libxrender
-      libxres
-      libxtst
-      libxxf86vm
-      libavif
-      libdrm
-      libei
-      SDL2
-      libdecor
-      libinput
-      libxkbcommon
-      gbenchmark
-      pixman
-      libcap
-      lcms
-      luajit
-    ]
-  );
+  ++ lib.optionals enableExecutable [
+    libdisplay-info
+    wlroots_0_20
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxi
+    libxmu
+    libxrender
+    libxres
+    libxtst
+    libxxf86vm
+    libavif
+    libdrm
+    libei
+    SDL2
+    libdecor
+    libinput
+    libxkbcommon
+    gbenchmark
+    pixman
+    libcap
+    lcms
+    luajit
+  ];
 
   postInstall = lib.optionalString enableExecutable ''
     # using patchelf unstable because the stable version corrupts the binary
