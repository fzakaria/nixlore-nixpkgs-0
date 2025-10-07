From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxker: add a desktop file
Date: Tue, 07 Oct 2025 20:35:15 +0000
Message-ID: <449641.patch.cc6a88501a5c@nixpkgs.nixlore.dev>
In-Reply-To: <449641@nixpkgs.nixlore.dev>
References: <449641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449641/commits/cc6a88501a5c4d5e884f729b6afdf6f06539f255
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxker/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/by-name/ox/oxker/package.nix b/pkgs/by-name/ox/oxker/package.nix
index 4741fd5b4726..07037c28429a 100644
--- a/pkgs/by-name/ox/oxker/package.nix
+++ b/pkgs/by-name/ox/oxker/package.nix
@@ -4,6 +4,8 @@
   fetchCrate,
   rustPlatform,
   nix-update-script,
+  makeDesktopItem,
+  copyDesktopItems,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,6 +27,36 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      desktopName = "oxker";
+      comment = finalAttrs.meta.description;
+      exec = finalAttrs.meta.mainProgram;
+      icon = "oxker";
+      terminal = true;
+      categories = [
+        "System"
+        "Utility"
+        "Monitor"
+        "ConsoleOnly"
+      ];
+      keywords = [
+        "docker"
+        "container"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    mkdir --parents $out/share/icons/hicolor/scalable/apps
+    cp .github/logo.svg $out/share/icons/hicolor/scalable/apps/oxker.svg
+  '';
+
   meta = {
     description = "Simple TUI to view & control docker containers";
     homepage = "https://github.com/mrjackwills/oxker";
