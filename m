From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qmplay2: add additional dependencies
Date: Mon, 29 Jun 2026 03:59:02 +0000
Message-ID: <536524.patch.869e3db8d027@nixpkgs.nixlore.dev>
In-Reply-To: <536524@nixpkgs.nixlore.dev>
References: <536524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536524/commits/869e3db8d027e3872e5e70ae50049e7c17500787
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds some missing build-time dependencies.
---
 pkgs/by-name/qm/qmplay2/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 46774f4b6203..8f146264e58f 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -18,13 +18,21 @@
   libxcb,
   ninja,
   pkg-config,
+  shaderc,
   qt5,
   qt6,
   taglib,
   vulkan-headers,
   vulkan-tools,
-  rubberband,
   deno,
+  expat,
+  libmpg123,
+  libogg,
+  libopenmpt,
+  libsysprof-capture,
+  libvorbis,
+  pipewire,
+  rubberband,
   # Configurable options
   qtVersion ? "6", # Can be 5 or 6
 }:
@@ -54,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
+    shaderc
   ]
   ++ lib.optionals (qtVersion == "6") [ qt6.wrapQtAppsHook ]
   ++ lib.optionals (qtVersion == "5") [ qt5.wrapQtAppsHook ];
@@ -76,6 +85,13 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers-qmplay2
     vulkan-tools
     deno
+    expat
+    libmpg123
+    libogg
+    libopenmpt
+    libsysprof-capture
+    libvorbis
+    pipewire
   ]
   ++ lib.optionals (qtVersion == "6") [
     rubberband
