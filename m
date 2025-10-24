From: "Roverp" <yar.zubaha@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scilab-bin: 6.1.1 -> 2026.0.0
Date: Fri, 24 Oct 2025 14:47:35 +0000
Message-ID: <455256.patch.f86c28216a16@nixpkgs.nixlore.dev>
In-Reply-To: <455256@nixpkgs.nixlore.dev>
References: <455256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455256/commits/f86c28216a167ec4c792a21417a450bee9c89d8c
X-GitHub-Login: Roverp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scilab-bin/package.nix | 46 ++++++++++++++++++--------
 1 file changed, 33 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index 3c6fd4251f41..c8f09ae318fe 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -8,24 +8,34 @@
   alsa-lib,
   ncurses5,
   xorg,
+  libgbm,
+  expat,
+  libxkbcommon,
+  pango,
+  cairo,
+  systemd,
+  at-spi2-core,
+  nss,
+  nspr,
+  cups,
 }:
 
 let
   pname = "scilab-bin";
-  version = "6.1.1";
+  version = "2026.0.0";
 
   srcs = {
     aarch64-darwin = fetchurl {
-      url = "https://www.utc.fr/~mottelet/scilab/download/${version}/scilab-${version}-accelerate-arm64.dmg";
-      sha256 = "sha256-L4dxD8R8bY5nd+4oDs5Yk0LlNsFykLnAM+oN/O87SRI=";
+      url = "https://www.scilab.org/download/${version}/scilab-${version}-arm64.dmg";
+      sha256 = "sha256-omfxtzQfkwmApDxbGlTKnzcptfdhjFJRlwW9oGWw1Ko=";
     };
     x86_64-darwin = fetchurl {
-      url = "https://www.utc.fr/~mottelet/scilab/download/${version}/scilab-${version}-x86_64.dmg";
-      sha256 = "sha256-tBeqzllMuogrGcJxGqEl2DdNXaiwok3yhzWSdlWY5Fc=";
+      url = "https://www.scilab.org/download/${version}/scilab-${version}-x86_64.dmg";
+      sha256 = "sha256-avnob3gFVS/6yMQnb6NBeKeQogX8n6hJIWijSQEGbxs=";
     };
     x86_64-linux = fetchurl {
-      url = "https://www.scilab.org/download/${version}/scilab-${version}.bin.linux-x86_64.tar.gz";
-      sha256 = "sha256-PuGnz2YdAhriavwnuf5Qyy0cnCeRHlWC6dQzfr7bLHk=";
+      url = "https://www.scilab.org/download/${version}/scilab-${version}.bin.x86_64-linux-gnu.tar.xz";
+      sha256 = "sha256-gAtaj1weThztFhjiRbfmqdQg0XMquU6LX5E/BeG+ilc=";
     };
   };
   src =
@@ -80,25 +90,35 @@ let
       meta
       ;
 
-    nativeBuildInputs = [
-      autoPatchelfHook
-    ];
+    nativeBuildInputs = [ autoPatchelfHook ];
 
     buildInputs = [
       alsa-lib
       ncurses5
       stdenv.cc.cc
+      # for JCEF
+      libgbm
+      expat
+      libxkbcommon
+      pango
+      cairo
+      systemd
+      at-spi2-core
+      nss
+      nspr
+      cups
     ]
     ++ (with xorg; [
       libX11
-      libXcursor
       libXext
-      libXft
       libXi
-      libXrandr
       libXrender
       libXtst
       libXxf86vm
+      libXrandr
+      libXcursor
+      libXcomposite
+      libXdamage
     ]);
 
     installPhase = ''
