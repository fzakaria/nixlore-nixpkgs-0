From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom: install app icon
Date: Sun, 12 Jul 2026 10:14:47 +0000
Message-ID: <541002.patch.7a92ffff174c@nixpkgs.nixlore.dev>
In-Reply-To: <541002@nixpkgs.nixlore.dev>
References: <541002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541002/commits/7a92ffff174c2f8ed0556feebf76d130d9d4b11b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 299a6fb08206ad55c64bc32fc9ac2ea688f73eb8)
---
 pkgs/by-name/al/alcom/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index 870741182607..b8dede7d42c8 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -52,6 +52,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = [ "no-self-updater" ];
   buildAndTestSubdir = subdir;
 
+  postInstall = ''
+    install -Dm644 ${subdir}/icons/icon.png $out/share/icons/hicolor/512x512/apps/ALCOM.png
+    for size in 32x32 64x64 128x128 128x128@2x; do
+      install -Dm644 ${subdir}/icons/$size.png $out/share/icons/hicolor/''${size%x}/apps/ALCOM.png
+    done
+  '';
+
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
