From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neowall: 0.4.3 -> 0.4.4
Date: Tue, 16 Dec 2025 18:55:10 +0000
Message-ID: <471433.patch.5ae2b3790228@nixpkgs.nixlore.dev>
In-Reply-To: <471433@nixpkgs.nixlore.dev>
References: <471433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471433/commits/5ae2b37902282db2dc10dbed91787cdcc7d36111
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neowall/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
index b5baa329fa86..36792da32959 100644
--- a/pkgs/by-name/ne/neowall/package.nix
+++ b/pkgs/by-name/ne/neowall/package.nix
@@ -3,8 +3,7 @@
   pkg-config,
   fetchFromGitHub,
   lib,
-  libglvnd,
-  mesa,
+  libGL,
   libX11,
   libXrandr,
   libpng,
@@ -13,31 +12,34 @@
   wayland-scanner,
   wayland-protocols,
   versionCheckHook,
+  meson,
+  ninja,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neowall";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "1ay1";
     repo = "neowall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wt9sNuUO2IIXlQAanDsWNjbqAaUH/jCzPoQYokl36OU=";
+    hash = "sha256-wm9dmWoB+AeygfhPKWYh2Dn1QrXKMJpTcgKPLl0VMTQ=";
   };
 
   nativeBuildInputs = [
     pkg-config
     wayland-scanner
+    meson
+    ninja
   ];
 
   buildInputs = [
     wayland
     wayland-protocols
-    mesa
     libX11
     libXrandr
-    libglvnd
+    libGL
     libpng
     libjpeg
   ];
