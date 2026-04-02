From: "djmaxus" <44438314+djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mpm-unwrapped: fix `passthru` attribute placement
Date: Thu, 02 Apr 2026 22:25:50 +0000
Message-ID: <506150.patch.afea58dd5066@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150/commits/afea58dd5066f7935ea3cdc022e143671288d29a
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpm-unwrapped/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
index d3f4af81e6d0..d17cfb55f60e 100644
--- a/pkgs/by-name/mp/mpm-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpm-unwrapped/package.nix
@@ -8,17 +8,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mpm-unwrapped";
   version = "2026.3";
 
-  passthru.supportedPlatforms = {
-    "aarch64-darwin" = {
-      mathworks_platform = "maca64";
-      hash = "sha256-ESqG7cmVvWfilKN/pM/f6bxPv5Vs8wJ5p2Ne8DD4dI8=";
-    };
-    "x86_64-linux" = {
-      mathworks_platform = "glnxa64";
-      hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
-    };
-  };
-
   src =
     let
       inherit (stdenvNoCC.hostPlatform) system;
@@ -48,6 +37,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  passthru.supportedPlatforms = {
+    "aarch64-darwin" = {
+      mathworks_platform = "maca64";
+      hash = "sha256-ESqG7cmVvWfilKN/pM/f6bxPv5Vs8wJ5p2Ne8DD4dI8=";
+    };
+    "x86_64-linux" = {
+      mathworks_platform = "glnxa64";
+      hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
+    };
+  };
+
   meta = {
     description = "MATLAB Package Manager";
     homepage = "https://www.mathworks.com/products/mpm.html";
