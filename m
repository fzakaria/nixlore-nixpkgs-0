From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] newsflash: prefer nix-update-script over gitUpdater
Date: Sun, 16 Nov 2025 19:14:52 +0000
Message-ID: <462330.patch.374bafe5144a@nixpkgs.nixlore.dev>
In-Reply-To: <462330@nixpkgs.nixlore.dev>
References: <462330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462330/commits/374bafe5144abe464903e52e1e2e194db63753d8
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newsflash/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index ec206d87410c..e5fbc803a9d7 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -22,7 +22,7 @@
   glib-networking,
   librsvg,
   gst_all_1,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -94,9 +94,11 @@ stdenv.mkDerivation (finalAttrs: {
   # For https://gitlab.com/news-flash/news_flash_gtk/-/blob/8e5fc4acf5ca6be5b8cd616466a17e7a273f9dda/src/meson.build#L47
   env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v.";
-    ignoredVersions = "(alpha|beta|rc)";
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v.(\\d+\\.\\d+\\.\\d+)$"
+    ];
   };
 
   meta = {
