From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-legend-of-edgar: fix cross
Date: Sun, 27 Jul 2025 16:33:08 +0000
Message-ID: <428875.patch.6d24712a8657@nixpkgs.nixlore.dev>
In-Reply-To: <428875@nixpkgs.nixlore.dev>
References: <428875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428875/commits/6d24712a865744f593ba59f6cfdab4333a13e42f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/th/the-legend-of-edgar/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/th/the-legend-of-edgar/package.nix b/pkgs/by-name/th/the-legend-of-edgar/package.nix
index 8504e66e4eb7..2f6ea059305b 100644
--- a/pkgs/by-name/th/the-legend-of-edgar/package.nix
+++ b/pkgs/by-name/th/the-legend-of-edgar/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  buildPackages,
   SDL2,
   SDL2_image,
   SDL2_mixer,
@@ -31,11 +32,25 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/riksweeney/edgar/commit/cec80a04d765fd2f6563d1cf060ad5000f9efe0a.patch";
       hash = "sha256-RJpIt7M3c989nXkWRTY+dIUGqqttyTTGx8s5u/iTWX4=";
     })
+
+    (fetchpatch {
+      # https://github.com/riksweeney/edgar/pull/68
+      name = "add-cross-compilation-support.patch";
+      url = "https://github.com/riksweeney/edgar/commit/9cc071d06b97e20aee3841c2eaa8078c6ed396d7.patch";
+      hash = "sha256-+yHzLgqBI8qgD40pSCmwF68SDDnC/4QdCXEz/g7l0a4=";
+    })
   ];
 
+  strictDeps = true;
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    pkg-config
+  ];
   nativeBuildInputs = [
     pkg-config
     gettext
+    zlib
   ];
 
   buildInputs = [
@@ -54,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "BIN_DIR=${placeholder "out"}/bin/"
+    "BUILD_CC=$(CC_FOR_BUILD)"
+    "BUILD_PKG_CONFIG=$(PKG_CONFIG_FOR_BUILD)"
   ];
 
   enableParallelBuilding = true;
