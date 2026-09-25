From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xremap: add full and pantheon variants
Date: Fri, 25 Sep 2026 10:05:05 +0000
Message-ID: <566795.patch.6ce0aad950fd@nixpkgs.nixlore.dev>
In-Reply-To: <566795@nixpkgs.nixlore.dev>
References: <566795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566795/commits/6ce0aad950fddad558acf076a65c9fd3d01347a1
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xremap/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
index ad65e67a37c6..35eb97dac91b 100644
--- a/pkgs/by-name/xr/xremap/package.nix
+++ b/pkgs/by-name/xr/xremap/package.nix
@@ -5,11 +5,16 @@
   pkg-config,
   xremap,
 
-  withVariant ? "wlroots",
+  withVariant ? "full",
 }:
 let
   variants = {
+    full = {
+      features = [ "full" ];
+      descriptionSuffix = "full variant";
+    };
     x11 = {
+      suffix = "-x11";
       features = [ "x11" ];
       descriptionSuffix = "X11";
     };
@@ -43,8 +48,13 @@ let
       features = [ "cosmic" ];
       descriptionSuffix = "Cosmic";
     };
+    pantheon = {
+      suffix = "-pantheon";
+      features = [ "pantheon" ];
+      descriptionSuffix = "Pantheon";
+    };
     socket = {
-      suffix = "";
+      suffix = "-socket";
       features = [ "socket" ];
       descriptionSuffix = "Socket client";
     };
