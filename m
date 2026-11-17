From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mslicer: fix build with system zstd
Date: Tue, 17 Nov 2026 17:51:48 +0000
Message-ID: <589598.patch.079e4bf6da2b@nixpkgs.nixlore.dev>
In-Reply-To: <589598@nixpkgs.nixlore.dev>
References: <589598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589598/commits/079e4bf6da2b3a57290ecf259e26f0eea68baf09
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ms/mslicer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
index f062635b7ee5..f0dbc680ef6f 100644
--- a/pkgs/by-name/ms/mslicer/package.nix
+++ b/pkgs/by-name/ms/mslicer/package.nix
@@ -4,9 +4,11 @@
   libglvnd,
   libxkbcommon,
   nix-update-script,
+  pkg-config,
   rustPlatform,
   vulkan-loader,
   wayland,
+  zstd,
   libxrandr,
   libxi,
   libxcursor,
@@ -30,11 +32,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     patchShebangs --build dist/msla_format/generate.sh
   '';
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     libglvnd
     libxkbcommon
     vulkan-loader
     wayland
+    zstd
     libxcursor
     libxrandr
     libxi
