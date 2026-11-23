From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] droidcam: enable strictDeps, structuredAttrs, modernize
Date: Mon, 23 Nov 2026 21:26:18 +0000
Message-ID: <592270.patch.4e1a975d6740@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/4e1a975d6740582fccf2f3819f3aa7d3dcadad79
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/droidcam/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dr/droidcam/package.nix b/pkgs/by-name/dr/droidcam/package.nix
index 3a54835156ae..31556332087f 100644
--- a/pkgs/by-name/dr/droidcam/package.nix
+++ b/pkgs/by-name/dr/droidcam/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "dev47apps";
     repo = "droidcam-linux-client";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-W9C6OPv/6KbIINPpSix3XM2rUnaFAcQTucBdZ40Mbx4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W9C6OPv/6KbIINPpSix3XM2rUnaFAcQTucBdZ40Mbx4=";
   };
 
   nativeBuildInputs = [
@@ -37,17 +37,19 @@ stdenv.mkDerivation (finalAttrs: {
     libappindicator
   ];
 
+  strictDeps = true;
+
   postPatch = ''
     substituteInPlace src/droidcam.c \
-      --replace "/opt/droidcam-icon.png" "$out/share/icons/hicolor/96x96/apps/droidcam.png"
+      --replace-fail "/opt/droidcam-icon.png" "$out/share/icons/hicolor/96x96/apps/droidcam.png"
     substituteInPlace droidcam.desktop \
-      --replace "/opt/droidcam-icon.png" "droidcam" \
-      --replace "/usr/local/bin/droidcam" "droidcam"
+      --replace-fail "/opt/droidcam-icon.png" "droidcam" \
+      --replace-fail "/usr/local/bin/droidcam" "droidcam"
   '';
 
   preBuild = ''
-    makeFlagsArray+=("JPEG=$(pkg-config --libs --cflags libturbojpeg)")
-    makeFlagsArray+=("USBMUXD=$(pkg-config --libs --cflags libusbmuxd-2.0)")
+    makeFlags+=("JPEG=$(pkg-config --libs --cflags libturbojpeg)")
+    makeFlags+=("USBMUXD=$(pkg-config --libs --cflags libusbmuxd-2.0)")
   '';
 
   installPhase = ''
@@ -60,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Linux client for DroidCam app";
     homepage = "https://github.com/dev47apps/droidcam-linux-client";
