From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] mixxc: actually pass list to lib.optionals
Date: Sat, 08 Aug 2026 02:12:19 +0000
Message-ID: <550369.patch.7e13ac5a2840@nixpkgs.nixlore.dev>
In-Reply-To: <550369@nixpkgs.nixlore.dev>
References: <550369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550369/commits/7e13ac5a2840a13758cece72f512ac3af305a30e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixxc/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
index d84b7b683227..464af36206b8 100644
--- a/pkgs/by-name/mi/mixxc/package.nix
+++ b/pkgs/by-name/mi/mixxc/package.nix
@@ -28,11 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--locked" ];
 
-  buildFeatures = [
-    (lib.optionals enableWayland "Wayland")
-    (lib.optionals enableX11 "X11")
-    (lib.optionals enableSass "Sass")
-  ];
+  buildFeatures =
+    lib.optionals enableWayland [ "Wayland" ]
+    ++ lib.optionals enableX11 [ "X11" ]
+    ++ lib.optionals enableSass [ "Sass" ];
 
   nativeBuildInputs = [
     pkg-config
@@ -43,9 +42,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libpulseaudio
     gtk4
-    (lib.optionals enableWayland gtk4-layer-shell)
-    (lib.optionals enableX11 libxcb)
-  ];
+  ]
+  ++ lib.optionals enableWayland [ gtk4-layer-shell ]
+  ++ lib.optionals enableX11 [ libxcb ];
 
   outputs = [
     "out"
