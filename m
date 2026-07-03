From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] capacities: 1.65.13 -> 1.68.2
Date: Fri, 03 Jul 2026 21:49:41 +0000
Message-ID: <538246.patch.70d27ada0077@nixpkgs.nixlore.dev>
In-Reply-To: <538246@nixpkgs.nixlore.dev>
References: <538246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538246/commits/70d27ada0077c8c4835740efa91cc5db9c894d39
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capacities/package.nix  | 10 +++++-----
 pkgs/by-name/ca/capacities/version.json |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index 2d6b69c385ee..945d23acc265 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -33,23 +33,23 @@ appimageTools.wrapType2 {
       --add-flags "--ozone-platform-hint=auto"
 
     # Check for required desktop file
-    if [ ! -f ${appimageContents}/capacities.desktop ]; then
+    if [ ! -f ${appimageContents}/io.capacities.app.desktop ]; then
       echo "Error: Missing .desktop file in ${appimageContents}"
       exit 1
     else
       # Install and modify the desktop file
-      install -m 444 -D ${appimageContents}/capacities.desktop $out/share/applications/capacities.desktop
-      substituteInPlace $out/share/applications/capacities.desktop \
+      install -m 444 -D ${appimageContents}/io.capacities.app.desktop $out/share/applications/io.capacities.app.desktop
+      substituteInPlace $out/share/applications/io.capacities.app.desktop \
         --replace-fail "Exec=AppRun" "Exec=capacities"
     fi
 
     # Check for required icon file
-    if [ ! -f ${appimageContents}/capacities.png ]; then
+    if [ ! -f ${appimageContents}/capacities.svg ]; then
       echo "Error: Missing icon file in ${appimageContents}"
       exit 1
     else
       # Resize and install the icon
-      ${lib.getExe imagemagick} ${appimageContents}/capacities.png -resize 512x512 capacities_512.png
+      ${lib.getExe imagemagick} ${appimageContents}/capacities.svg -resize 512x512 capacities_512.png
       install -m 444 -D capacities_512.png $out/share/icons/hicolor/512x512/apps/capacities.png
     fi
   '';
diff --git a/pkgs/by-name/ca/capacities/version.json b/pkgs/by-name/ca/capacities/version.json
index 21102029f82a..e81e293ff73f 100644
--- a/pkgs/by-name/ca/capacities/version.json
+++ b/pkgs/by-name/ca/capacities/version.json
@@ -1,5 +1,5 @@
 {
-  "url": "https://web.archive.org/web/20260518194627/https://2vks4.upcloudobjects.com/capacities-desktop-app/Capacities-1.65.13.AppImage",
-  "sha256": "sha256-ATiX1h9hXmKMFtY6OEyZEoJ/SxJGgbj5/QZwFF1sfFQ=",
-  "version": "1.65.13"
+  "url": "https://web.archive.org/web/20260817204316/https://2vks4.upcloudobjects.com/capacities-desktop-app/Capacities-1.68.2.AppImage",
+  "sha256": "08vgblqa913q01qlw79k8wdi6nxmrza5fh2d60j5w9m4zd6f9d6m",
+  "version": "1.68.2"
 }
