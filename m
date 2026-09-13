From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdenlive: fix GTK3 GSettings schema lookup
Date: Sun, 13 Sep 2026 17:49:53 +0000
Message-ID: <562963.patch.00bee3c53943@nixpkgs.nixlore.dev>
In-Reply-To: <562963@nixpkgs.nixlore.dev>
References: <562963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562963/commits/00bee3c5394332fcdc39ec5020d8445419376a56
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdenlive/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index b513ac97bd14..7f5e226f4d89 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -17,6 +17,8 @@
   opentimelineio,
   frei0r,
   qtimageformats,
+  wrapGAppsNoGuiHook,
+  gtk3,
 }:
 mkKdeDerivation {
   pname = "kdenlive";
@@ -36,6 +38,8 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
+    wrapGAppsNoGuiHook
+    gtk3
   ];
 
   extraBuildInputs = [
@@ -43,7 +47,7 @@ mkKdeDerivation {
     qtmultimedia
     qtnetworkauth
     qtimageformats # UI uses webp images
-
+    gtk3
     kddockwidgets
     qqc2-desktop-style
     kio-extras
