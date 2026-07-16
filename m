From: "screwys" <screwygit@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.8.0 -> 0.9.0
Date: Thu, 16 Jul 2026 21:48:00 +0000
Message-ID: <542721.patch.5b1b43076eee@nixpkgs.nixlore.dev>
In-Reply-To: <542721@nixpkgs.nixlore.dev>
References: <542721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542721/commits/5b1b43076eee4720ea4f484c0a9d0d5f56713feb
X-GitHub-Login: screwys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index 3c33566d6d08..bf5e8744a4cf 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   cacert,
-  gdk-pixbuf,
+  glib,
   gettext,
   gst_all_1,
   gtk4,
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rufin";
-  version = "0.8.0";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "screwys";
     repo = "Rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N2JM0sRg32lQhRhajwfla0SVhxBgEp5cVEetFOXBqKE=";
+    hash = "sha256-VYuM0SAAvoQ/H4dufgoPFNIYwwEjpctqiElrKPi5D+E=";
   };
 
-  cargoHash = "sha256-1KTEVLqlvgUO02hLnTbqjdfPS5z8Ra6qQG5s5H0S2fY=";
+  cargoHash = "sha256-a0VPqbw2rjOzRjYpk8NoI2mq9LxFd6BBJ/AmE3tyVR4=";
 
   strictDeps = true;
 
@@ -36,8 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    gdk-pixbuf
-    gettext
+    glib
     gtk4
     libadwaita
   ]
@@ -75,7 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 -t "$out/share/icons/hicolor/64x64/apps" \
       data/icons/hicolor/64x64/apps/*.png
 
-    for po_file in locales/*.po; do
+    for po_file in crates/localization/locales/*.po; do
       if [ -f "$po_file" ]; then
         lang="$(basename "$po_file" .po)"
         mkdir -p "$out/share/locale/$lang/LC_MESSAGES"
