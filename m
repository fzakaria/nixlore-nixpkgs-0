From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zelda64recomp: fix building with gcc16
Date: Wed, 30 Sep 2026 22:09:06 +0000
Message-ID: <568797.patch.0a8334fd71cf@nixpkgs.nixlore.dev>
In-Reply-To: <568797@nixpkgs.nixlore.dev>
References: <568797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568797/commits/0a8334fd71cf3bcdac3435e03941abc141f9854b
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zelda64recomp/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ze/zelda64recomp/package.nix b/pkgs/by-name/ze/zelda64recomp/package.nix
index f38f86a5b23c..fd7c1cbdef07 100644
--- a/pkgs/by-name/ze/zelda64recomp/package.nix
+++ b/pkgs/by-name/ze/zelda64recomp/package.nix
@@ -19,6 +19,7 @@
   n64recomp,
   directx-shader-compiler,
   forceX11 ? false,
+  fetchpatch,
 }:
 
 let
@@ -55,6 +56,17 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  patches = [
+    # Fix building with gcc16
+    (fetchpatch {
+      name = "rmlui-cstdint.patch";
+      url = "https://github.com/mikke89/RmlUi/commit/8c27b0a5cb601a3c57ecddc6ce8769ca93a97cb8.patch";
+      stripLen = 1;
+      extraPrefix = "lib/RmlUi/";
+      hash = "sha256-oIyPlnBsLcrGIbylT16i5SLttyXmzF5ZP1js/JDRG3o=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     copyDesktopItems
