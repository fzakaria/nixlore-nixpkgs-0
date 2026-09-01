From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] recon: add desktop item
Date: Tue, 01 Sep 2026 14:21:03 +0000
Message-ID: <558820.patch.c0c47d35ed63@nixpkgs.nixlore.dev>
In-Reply-To: <558820@nixpkgs.nixlore.dev>
References: <558820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558820/commits/c0c47d35ed63377936abbd67cedd45abd980ee7f
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recon/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/re/recon/package.nix b/pkgs/by-name/re/recon/package.nix
index af45a1ca039a..78756c9d2a41 100644
--- a/pkgs/by-name/re/recon/package.nix
+++ b/pkgs/by-name/re/recon/package.nix
@@ -2,7 +2,9 @@
   lib,
   flutter347,
   fetchFromGitHub,
+  copyDesktopItems,
   nix-update-script,
+  makeDesktopItem,
 }:
 
 flutter347.buildFlutterApplication (finalAttrs: {
@@ -18,8 +20,26 @@ flutter347.buildFlutterApplication (finalAttrs: {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
+  nativeBuildInputs = [ copyDesktopItems ];
+
   passthru.updateScript = nix-update-script { };
 
+  postInstall = ''
+    install -Dm644 assets/images/logo512.png "$out/share/icons/hicolor/512x512/apps/recon.png"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "recon";
+      icon = "recon";
+      exec = "recon %u";
+      terminal = false;
+      desktopName = "Recon";
+      comment = "Contacts app for Resonite, built with flutter";
+      categories = [ "Utility" ];
+    })
+  ];
+
   meta = {
     description = "Contacts app for Resonite, built with flutter";
     homepage = "https://github.com/Nutcake/Recon";
