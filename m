From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] guitarix: fix cross-compilation
Date: Mon, 15 Dec 2025 03:52:27 +0000
Message-ID: <470920.patch.21b26027c9b8@nixpkgs.nixlore.dev>
In-Reply-To: <470920@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920/commits/21b26027c9b8dcdf2a0d1a65a7e02fb301d962d2
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksey Sidorov <83360+alekseysidorov@users.noreply.github.com>
---
 pkgs/by-name/gu/guitarix/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
index ebe5c1f5077a..33009903f357 100644
--- a/pkgs/by-name/gu/guitarix/package.nix
+++ b/pkgs/by-name/gu/guitarix/package.nix
@@ -42,6 +42,7 @@
     else
       false,
   enableNSM ? true, # Enables NSM support
+  enableSse ? stdenv.hostPlatform.isx86, # Enables support for SSE CPU extensions
   optimizationSupport ? null,
   withAvahi ? true,
   withBluez ? stdenv.hostPlatform.isLinux,
@@ -66,12 +67,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/trunk";
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     gettext
     hicolor-icon-theme
     intltool
     pkg-config
     python3
+    sassc
     wafHook
     wrapGAppsHook3
   ]
@@ -98,7 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
     lilv
     lrdf
     lv2
-    sassc
   ]
   ++ lib.optional withAvahi avahi
   ++ lib.optional withBluez bluez
@@ -124,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!enableFaust) "--no-faust"
   ++ lib.optional (!enableNSM) "--no-nsm"
   ++ lib.optional enableOptimization "--optimization"
+  ++ lib.optional (!enableSse) "--disable-sse"
   ++ lib.optional (!withAvahi) "--no-avahi"
   ++ lib.optional (!withBluez) "--no-bluez"
   ++ lib.optional (!withZitaConvolver) "--includeconvolver"
