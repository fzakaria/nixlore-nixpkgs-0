From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-desktop: 0.106.1 -> 0.107.0
Date: Mon, 16 Nov 2026 10:38:07 +0000
Message-ID: <588960.patch.0c1f2bdef79c@nixpkgs.nixlore.dev>
In-Reply-To: <588960@nixpkgs.nixlore.dev>
References: <588960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588960/commits/0c1f2bdef79cf578396ce6c73a4ccaf8b2ae5ca5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilium-desktop/package.nix | 12 ++++++------
 pkgs/by-name/tr/trilium-server/package.nix  |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
index d1565ada4a06..c5ed8c7eab19 100644
--- a/pkgs/by-name/tr/trilium-desktop/package.nix
+++ b/pkgs/by-name/tr/trilium-desktop/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   makeBinaryWrapper,
   # use specific electron since it has to load a compiled module
-  electron_44,
+  electron_45,
   autoPatchelfHook,
   makeDesktopItem,
   copyDesktopItems,
@@ -15,7 +15,7 @@
 
 let
   pname = "trilium-desktop";
-  version = "0.106.1";
+  version = "0.107.0";
 
   triliumSource = os: arch: hash: {
     url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-v${version}-${os}-${arch}.zip";
@@ -26,9 +26,9 @@ let
   darwinSource = triliumSource "macos";
 
   # exposed like this for update.sh
-  x86_64-linux.hash = "sha256-17vbwXptOxJfDHaTU0XptKktiJ0StHCR4h/u0ZZtDtw=";
-  aarch64-linux.hash = "sha256-ld7p3Dk1NAfXO6JchulzdQPfhkYR4QemiXGBnTLsfpo=";
-  aarch64-darwin.hash = "sha256-sexaeZ+saWNd8euPKUDyHAf3bnY4gGSfEj9yNFWiaCs=";
+  x86_64-linux.hash = "sha256-pv6WquROAy8YJFLC7zmm/VZGIVO/FRvQu6ezvgaTebo=";
+  aarch64-linux.hash = "sha256-p5naczop+OoL9u/vGrnJ/Io47s0R1XgKMLPuWDllow8=";
+  aarch64-darwin.hash = "sha256-I5xRMcKSJWvePRd665/V4Ypcn30Q1ffbZ435jH8zjs0=";
 
   sources = {
     x86_64-linux = linuxSource "x64" x86_64-linux.hash;
@@ -109,7 +109,7 @@ let
       asar pack $tmp/ $out/share/trilium/resources/app.asar
       rm -rf $tmp
 
-      makeWrapper ${lib.getExe electron_44} $out/bin/trilium \
+      makeWrapper ${lib.getExe electron_45} $out/bin/trilium \
         "''${gappsWrapperArgs[@]}" \
         --set-default ELECTRON_IS_DEV 0 \
         --add-flags $out/share/trilium/resources/app.asar
diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index 969ecb51f6eb..9107bfc428d2 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  version = "0.106.1";
+  version = "0.107.0";
 
   serverSource_x64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-x64.tar.xz";
-  serverSource_x64.hash = "sha256-WbWR275Cizo4pJPYlUuwOE8RjFyT5F2b/YuJJwwo1iA=";
+  serverSource_x64.hash = "sha256-ohe1rHAuS9nUAc/VxunuJfCm9KDGc0XGW9Z9yGY9Pc4=";
   serverSource_arm64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-arm64.tar.xz";
-  serverSource_arm64.hash = "sha256-COw0h0egWCX7Bhtz9LewYC2Y9xx8Tf7KZqBa93DbvsE=";
+  serverSource_arm64.hash = "sha256-XdWgbTUPT4cuvsC3Fw6u9ImVX3a6YtmekyVpeMyQIoE=";
 
   serverSource =
     if stdenv.hostPlatform.isx86_64 then
