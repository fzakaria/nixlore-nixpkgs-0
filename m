From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] supertuxkart-server: fix build on darwin
Date: Sat, 05 Dec 2026 07:23:37 +0000
Message-ID: <597828.patch.66e57a73a5be@nixpkgs.nixlore.dev>
In-Reply-To: <597828@nixpkgs.nixlore.dev>
References: <597828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597828/commits/66e57a73a5be0dbdc255098e31e2f047b7e57a94
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/su/supertuxkart/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
index 1d488138765c..112b3cf25f97 100644
--- a/pkgs/by-name/su/supertuxkart/package.nix
+++ b/pkgs/by-name/su/supertuxkart/package.nix
@@ -26,6 +26,8 @@
   libsamplerate,
   libsquish,
   shaderc,
+  moltenvk,
+  vulkan-headers,
   nix-update-script,
   serverOnly ? false,
   nameSuffix ? "",
@@ -89,7 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) libopenglrecorder
     ++ lib.optional stdenv.hostPlatform.isLinux openal
     ++ lib.optional stdenv.hostPlatform.isDarwin libsamplerate
-  );
+  )
+  # DLOPEN_MOLTENVK is off in server-only builds on Apple, so the graphics
+  # engine headers include vulkan/vulkan.h and MoltenVK/mvk_private_api.h
+  ++ lib.optionals (serverOnly && stdenv.hostPlatform.isDarwin) [
+    moltenvk
+    vulkan-headers
+  ];
 
   cmakeFlags = [
     "-DSERVER_ONLY=${if serverOnly then "ON" else "OFF"}"
@@ -202,8 +210,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
     changelog = "https://github.com/supertuxkart/stk-code/blob/${finalAttrs.version}/CHANGELOG.md";
-    # supertuxkart-server never built on darwin since first introduction in nixpkgs
-    # see https://hydra.nixos.org/build/345422087
-    broken = stdenv.hostPlatform.isDarwin && serverOnly;
   };
 })
