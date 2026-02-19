From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] zeroad-unwrapped: move NIX_CFLAGS_LINK vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:05:58 +0000
Message-ID: <492176.patch.3042c2a9f042@nixpkgs.nixlore.dev>
In-Reply-To: <492176@nixpkgs.nixlore.dev>
References: <492176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492176/commits/3042c2a9f042e83a33bd9e0b57a8f364252e38bc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroad-unwrapped/package.nix | 24 +++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
index 6e4a62bbbb37..e21726f93b96 100644
--- a/pkgs/by-name/ze/zeroad-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
@@ -87,18 +87,20 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withEditor wxGTK32;
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${xorgproto}/include"
-    "-I${libx11.dev}/include"
-    "-I${libxcursor.dev}/include"
-    "-I${SDL2}/include/SDL2"
-    "-I${fmt_9.dev}/include"
-    "-I${nvidia-texture-tools.dev}/include"
-  ];
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-I${xorgproto}/include"
+      "-I${libx11.dev}/include"
+      "-I${libxcursor.dev}/include"
+      "-I${SDL2}/include/SDL2"
+      "-I${fmt_9.dev}/include"
+      "-I${nvidia-texture-tools.dev}/include"
+    ];
 
-  NIX_CFLAGS_LINK = toString [
-    "-L${nvidia-texture-tools.lib}/lib/static"
-  ];
+    NIX_CFLAGS_LINK = toString [
+      "-L${nvidia-texture-tools.lib}/lib/static"
+    ];
+  };
 
   patches = [
     ./rootdir_env.patch
