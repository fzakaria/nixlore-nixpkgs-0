From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] faircamp: fix darwin
Date: Mon, 23 Nov 2026 19:21:54 +0000
Message-ID: <592227.patch.232cd2a0a818@nixpkgs.nixlore.dev>
In-Reply-To: <592227@nixpkgs.nixlore.dev>
References: <592227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592227/commits/232cd2a0a818478515fef402ff9a494e74c16add
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2.0 update brought with it a GUI but the added wayland dependencies
are not needed (or available) on darwin
---
 pkgs/by-name/fa/faircamp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/faircamp/package.nix b/pkgs/by-name/fa/faircamp/package.nix
index 1248c471247c..727b5f904040 100644
--- a/pkgs/by-name/fa/faircamp/package.nix
+++ b/pkgs/by-name/fa/faircamp/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromCodeberg,
   makeBinaryWrapper,
@@ -43,20 +44,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libopus
+    zstd
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     fontconfig
     dbus
     glib
     libglvnd
-    libopus
     libxkbcommon
     wayland
-    zstd
   ];
 
   # Force linking to libEGL, which is always dlopen()ed, to
   # libwayland-client & libxkbcommon, which is dlopen()ed based on the
   # winit backend, and to libdbus-1, which is dlopen()ed by rfd to open file dialogs.
-  env.NIX_LDFLAGS = toString [
+  env.NIX_LDFLAGS = lib.optionalString (!stdenv.hostPlatform.isDarwin) (toString [
     "--push-state"
     "--no-as-needed"
     "-lEGL"
@@ -64,7 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "-lwayland-client"
     "-lxkbcommon"
     "--pop-state"
-  ];
+  ]);
 
   postInstall = ''
     for program in "$out/bin/faircamp" "$out/bin/faircamp-cli"; do
