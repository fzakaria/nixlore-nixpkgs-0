From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openterface-qt: 0.3.18 -> 0.5.28
Date: Thu, 20 Aug 2026 18:27:13 +0000
Message-ID: <554774.patch.69902e061b78@nixpkgs.nixlore.dev>
In-Reply-To: <554774@nixpkgs.nixlore.dev>
References: <554774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554774/commits/69902e061b7885cefee27d8d15bf353e55036f65
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openterface-qt/package.nix | 25 +++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
index a23e80556e6e..5e2a121aee33 100644
--- a/pkgs/by-name/op/openterface-qt/package.nix
+++ b/pkgs/by-name/op/openterface-qt/package.nix
@@ -7,6 +7,12 @@
   writeText,
   qt6,
   libusb1,
+
+  libva,
+  nix-update-script,
+  udev,
+  pkg-config,
+  ffmpeg,
 }:
 let
   # Based on upstream instructions: https://github.com/TechxArtisanStudio/Openterface_QT#for-linux-users
@@ -22,29 +28,39 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openterface-qt";
-  version = "0.3.18";
+  version = "0.5.28";
+
   src = fetchFromGitHub {
     owner = "TechxArtisanStudio";
     repo = "Openterface_QT";
-    rev = "${finalAttrs.version}";
-    hash = "sha256-yD71UOi6iRd9N3NeASUzqoeHMcTYIqkysAfxRm7GkOA=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-MHmTG/9b/BZFPcIBtCrZrQe4uFQ/tttbQMZUpDCwRuc=";
   };
+
   nativeBuildInputs = [
+    pkg-config
     copyDesktopItems
     qt6.wrapQtAppsHook
     qt6.qmake
     qt6.qttools
   ];
+
   buildInputs = [
     libusb1
     qt6.qtbase
     qt6.qtmultimedia
     qt6.qtserialport
     qt6.qtsvg
+    qt6.qthttpserver
+    udev
+    ffmpeg
+    libva
   ];
+
   preBuild = ''
     lrelease openterfaceQT.pro
   '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
@@ -69,6 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # use a github releases for autoupdate
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
   meta = {
     description = "Openterface mini-KVM host application for linux";
     homepage = "https://github.com/TechxArtisanStudio/Openterface_QT";
