From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knossosnet: add desktop file
Date: Sat, 08 Nov 2025 12:50:27 +0000
Message-ID: <459741.patch.237843684513@nixpkgs.nixlore.dev>
In-Reply-To: <459741@nixpkgs.nixlore.dev>
References: <459741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459741/commits/237843684513162e73f642df94a7a77aa3235039
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 5024caa554e4..3b016a4583a8 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -4,6 +4,8 @@
   lib,
   openal,
   dotnetCorePackages,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 
 buildDotnetModule rec {
@@ -25,6 +27,23 @@ buildDotnetModule rec {
 
   runtimeDeps = [ openal ];
 
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "knossos";
+      exec = "Knossos.NET";
+      icon = "knossos";
+      desktopName = "Knossos.NET";
+      comment = "Multi-platform launcher for Freespace 2 Open";
+      categories = [ "Game" ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 $src/packaging/linux/knossos-512.png $out/share/icons/hicolor/512x512/apps/knossos.png
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/KnossosNET/Knossos.NET";
     description = "Multi-platform launcher for Freespace 2 Open";
