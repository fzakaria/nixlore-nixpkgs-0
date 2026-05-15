From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brush-splat: 0.2.0 -> 0.3.0
Date: Fri, 15 May 2026 18:30:33 +0000
Message-ID: <520583.patch.7b95f9d45427@nixpkgs.nixlore.dev>
In-Reply-To: <520583@nixpkgs.nixlore.dev>
References: <520583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520583/commits/7b95f9d45427a77c5c60be5e032ed3a62329d60d
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brush-splat/package.nix | 44 ++++++++++++++-----------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/br/brush-splat/package.nix b/pkgs/by-name/br/brush-splat/package.nix
index c697d89714ee..777815edf809 100644
--- a/pkgs/by-name/br/brush-splat/package.nix
+++ b/pkgs/by-name/br/brush-splat/package.nix
@@ -3,52 +3,46 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  bzip2,
   libxkbcommon,
-  sqlite,
   vulkan-loader,
   zstd,
   stdenv,
   wayland,
   nix-update-script,
   versionCheckHook,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brush-splat";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "ArthurBrussee";
     repo = "brush";
-    tag = finalAttrs.version;
-    hash = "sha256-IvsHYCM/M2hHozzKwovgXpcW1b7MSEGneU62y1k8U9U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xVYZrQUgHxaefAMmSXG/rrVlCr0H5lRmyyXtRmOtbTU=";
   };
 
-  cargoHash = "sha256-7cJj5L8ggkBP9SDaYMtY9xIAHVAhi8cTD/0pncUaHbI=";
-
-  # Force linking to libEGL, which is always dlopen()ed, and to
-  # libwayland-client & libxkbcommon, which is dlopen()ed based on the
-  # winit backend.
-  env.NIX_LDFLAGS = toString [
-    "--no-as-needed"
-    "-lvulkan"
-    "-lwayland-client"
-    "-lxkbcommon"
-  ];
+  cargoHash = "sha256-KBgE0fiaUEsGuAYGhBjqMX7ftj5JnGggH86brxq6280=";
 
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
-    bzip2
-    libxkbcommon
-    sqlite
-    vulkan-loader
     zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    vulkan-loader
     wayland
   ];
 
@@ -56,6 +50,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath "${
+      lib.makeLibraryPath [
+        vulkan-loader
+        wayland
+        libxkbcommon
+      ]
+    }" $out/bin/brush_app
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
