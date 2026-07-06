From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sdrangel: fix macOS build by disabling qtwebengine & libunwind
Date: Mon, 06 Jul 2026 16:31:24 +0000
Message-ID: <539009.patch.679bd0b4a6f3@nixpkgs.nixlore.dev>
In-Reply-To: <539009@nixpkgs.nixlore.dev>
References: <539009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539009/commits/679bd0b4a6f30d900ddb92c330b26f3d8cf52f8c
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrangel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index a93b8ddab524..4322a0d654e4 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     libogg
     libopus
     libpulseaudio
-    libunwind
     libusb1
     limesuite
     mbelib
@@ -104,7 +103,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtspeech
     qt6Packages.qttools
     qt6Packages.qtwebsockets
-    qt6Packages.qtwebengine
     rnnoise
     rtl-sdr
     serialdv
@@ -115,7 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     inmarsatc
+    libunwind
     qt6Packages.qtwayland
+    qt6Packages.qtwebengine
   ]
   ++ lib.optionals withSDRplay [ sdrplay ];
 
