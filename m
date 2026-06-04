From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixel-code: use installFonts, build from source
Date: Thu, 04 Jun 2026 00:15:10 +0000
Message-ID: <527795.patch.3cbef012f0ad@nixpkgs.nixlore.dev>
In-Reply-To: <527795@nixpkgs.nixlore.dev>
References: <527795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527795/commits/3cbef012f0ad729a14f98783e5c30e4b866ddec4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixel-code/package.nix | 50 ++++++++++++++++++++------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pi/pixel-code/package.nix b/pkgs/by-name/pi/pixel-code/package.nix
index 79bc76ddec90..f569e9424405 100644
--- a/pkgs/by-name/pi/pixel-code/package.nix
+++ b/pkgs/by-name/pi/pixel-code/package.nix
@@ -1,25 +1,53 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
+  installFonts,
+  python3,
+  woff2,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pixel-code";
   version = "2.2";
 
-  src = fetchzip {
-    url = "https://github.com/qwerasd205/PixelCode/releases/download/v${version}/otf.zip";
-    hash = "sha256-GNYEnv0bIWz5d8821N46FD2NBNBf3Dd7DNqjSdJKDoE=";
-    stripRoot = false;
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "qwerasd205";
+    repo = "PixelCode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jpOj6MndjCTTPESIjh3VJW1FKK5n99W8GBgPqloaKFM=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [
+    (python3.withPackages (
+      ps: with ps; [
+        fontmake
+        fonttools
+        ufolib2
+        pillow
+      ]
+    ))
+    woff2
+    installFonts
+  ];
 
-    install -D -m444 -t $out/share/fonts/opentype $src/otf/*.otf
+  postPatch = ''
+        substituteInPlace src/build.sh \
+          --replace-fail \
+    '# Activate python virtual environment.
+    ../activate.sh
+    source ../.venv/bin/activate' ""
+  '';
 
-    runHook postInstall
+  buildPhase = ''
+    runHook preBuild
+    src/build.sh
+    runHook postBuild
   '';
 
   meta = {
@@ -28,4 +56,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ mattpolzin ];
   };
-}
+})
