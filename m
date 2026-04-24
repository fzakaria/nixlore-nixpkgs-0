From: "FraioVeio" <fraiomobile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] anydesk: add missing aarch64 dependencies
Date: Fri, 24 Apr 2026 09:47:27 +0000
Message-ID: <513039.patch.effcd023cb4b@nixpkgs.nixlore.dev>
In-Reply-To: <513039@nixpkgs.nixlore.dev>
References: <513039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513039/commits/effcd023cb4b5372836b280d0335a2d1b3ed8adf
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anydesk/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 3d1e6d1a197b..5e0d5804dbf2 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -42,6 +42,9 @@
   copyDesktopItems,
   pulseaudio,
   udev,
+  libxkbcommon,
+  wayland,
+  libepoxy,
 }:
 
 let
@@ -100,6 +103,9 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxrender
     udev
+    libxkbcommon
+    wayland
+    libepoxy
   ];
 
   nativeBuildInputs = [
@@ -188,6 +194,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
     ];
     mainProgram = "anydesk";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ fraioveio ];
   };
 })
