From: "screwys" <screwygit@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.9.0 -> 0.12.0
Date: Sun, 02 Aug 2026 19:58:21 +0000
Message-ID: <548542.patch.5e3f85e2f6e4@nixpkgs.nixlore.dev>
In-Reply-To: <548542@nixpkgs.nixlore.dev>
References: <548542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548542/commits/5e3f85e2f6e484c0292d6688155475ba1844e389
X-GitHub-Login: screwys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index bf5e8744a4cf..f6ba4868c91a 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rufin";
-  version = "0.9.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "screwys";
     repo = "Rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VYuM0SAAvoQ/H4dufgoPFNIYwwEjpctqiElrKPi5D+E=";
+    hash = "sha256-1kxZthQ8A+cNJSc/BO8V06bwbLOdTQT/cYqxMVZg5Yw=";
   };
 
-  cargoHash = "sha256-a0VPqbw2rjOzRjYpk8NoI2mq9LxFd6BBJ/AmE3tyVR4=";
+  cargoHash = "sha256-S+Jt95zPBjymhp5wnx6EIsTgHkKwOb6KklsT9dBhdDA=";
 
   strictDeps = true;
 
@@ -57,6 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = false;
 
   postInstall = ''
+    install -Dm644 data/japanese-readings.dic \
+      "$out/share/rufin/japanese-readings.dic"
+    install -Dm644 data/japanese-readings.LICENSE \
+      "$out/share/licenses/rufin/japanese-readings.LICENSE"
     install -Dm644 data/io.github.screwys.Rufin.desktop \
       "$out/share/applications/io.github.screwys.Rufin.desktop"
     substituteInPlace "$out/share/applications/io.github.screwys.Rufin.desktop" \
@@ -92,7 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   meta = {
-    description = "Native GTK music client for Jellyfin";
+    description = "Native GTK4/libadwaita music client for Jellyfin, Subsonic, Navidrome and local libraries written in Rust";
     homepage = "https://github.com/screwys/Rufin";
     changelog = "https://github.com/screwys/Rufin/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
