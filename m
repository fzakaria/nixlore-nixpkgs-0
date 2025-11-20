From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-online-accounts-gtk: 3.50.7 -> 3.50.8
Date: Thu, 20 Nov 2025 00:37:20 +0000
Message-ID: <463333.patch.e7477f70ee00@nixpkgs.nixlore.dev>
In-Reply-To: <463333@nixpkgs.nixlore.dev>
References: <463333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463333/commits/e7477f70ee00d463206ae55d9b79cdbec51634d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/gnome-online-accounts-gtk/compare/3.50.7...3.50.8
---
 pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix b/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
index ef4e232f9b7d..63428397976d 100644
--- a/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
+++ b/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
@@ -11,17 +11,18 @@
   gnome-online-accounts,
   gtk4,
   libadwaita,
+  xapp-symbolic-icons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-online-accounts-gtk";
-  version = "3.50.7";
+  version = "3.50.8";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "gnome-online-accounts-gtk";
     rev = finalAttrs.version;
-    hash = "sha256-CFPaCx3tfOIoovm9AXofBdZzl/Rxiz5RVOrVKCuxZbI=";
+    hash = "sha256-DcW88Zx8uoxOL+2mV7uBIsnmQEuy02tbAO1ljf0ZigQ=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita # for goa-backend
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : ${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}
+    )
+  '';
+
   meta = with lib; {
     description = "Online accounts configuration utility";
     homepage = "https://github.com/xapp-project/gnome-online-accounts-gtk";
