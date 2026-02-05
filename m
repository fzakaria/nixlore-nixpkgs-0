From: "Initsnow" <79002121+Initsnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] czkawka: Fix Krokiet GUI startup on Wayland
Date: Thu, 05 Feb 2026 11:06:16 +0000
Message-ID: <487201.patch.f07a29c5abaf@nixpkgs.nixlore.dev>
In-Reply-To: <487201@nixpkgs.nixlore.dev>
References: <487201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487201/commits/f07a29c5abafbcfbdb69f82bfdc580db24fb8edd
X-GitHub-Login: Initsnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cz/czkawka/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
index 496d56dda6ce..578d2a70e774 100644
--- a/pkgs/by-name/cz/czkawka/package.nix
+++ b/pkgs/by-name/cz/czkawka/package.nix
@@ -4,15 +4,19 @@
   cairo,
   callPackage,
   fetchFromGitHub,
+  fontconfig,
   gdk-pixbuf,
   glib,
   gobject-introspection,
   gtk4,
+  libglvnd,
+  libxkbcommon,
   pango,
   pkg-config,
   rustPlatform,
   stdenv,
   testers,
+  wayland,
   wrapGAppsHook4,
   xvfb-run,
   versionCheckHook,
@@ -41,10 +45,14 @@ let
     buildInputs = [
       atk
       cairo
+      fontconfig
       gdk-pixbuf
       glib
       gtk4
+      libglvnd
+      libxkbcommon
       pango
+      wayland
     ];
 
     nativeCheckInputs = [ xvfb-run ];
@@ -66,6 +74,20 @@ let
       install -Dm444 -t $out/share/icons/hicolor/scalable/apps data/icons/com.github.qarmin.czkawka-symbolic.svg
       install -Dm444 -t $out/share/metainfo data/com.github.qarmin.czkawka.metainfo.xml
     '';
+    dontWrapGApps = true;
+
+    postFixup = ''
+      wrapGApp $out/bin/czkawka_gui
+
+      patchelf --add-rpath "${
+        lib.makeLibraryPath [
+          fontconfig
+          libglvnd
+          libxkbcommon
+          wayland
+        ]
+      }" $out/bin/krokiet
+    '';
 
     nativeInstallCheckInputs = [
       versionCheckHook
