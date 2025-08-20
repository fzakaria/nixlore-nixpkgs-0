From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rewaita: 1.0.1 -> 1.0.5
Date: Wed, 20 Aug 2025 18:07:14 +0000
Message-ID: <435343.patch.d5db78d7d439@nixpkgs.nixlore.dev>
In-Reply-To: <435343@nixpkgs.nixlore.dev>
References: <435343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435343/commits/d5db78d7d43940e78ed72e3907ce73ecf0f48124
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SwordPuffin/Rewaita/compare/v1.0.1...v1.0.5

Changelog: https://github.com/SwordPuffin/Rewaita/releases/tag/v1.0.5
---
 pkgs/by-name/re/rewaita/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index 8709a6ea7dad..0db17edfe709 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -12,10 +12,11 @@
   appstream-glib,
   blueprint-compiler,
   libadwaita,
+  libportal,
   nix-update-script,
 }:
 let
-  version = "1.0.1";
+  version = "1.0.5";
 in
 python3Packages.buildPythonApplication {
   pname = "rewaita";
@@ -26,16 +27,12 @@ python3Packages.buildPythonApplication {
     owner = "SwordPuffin";
     repo = "Rewaita";
     tag = "v${version}";
-    hash = "sha256-adSXq+DFw3IQxNuUkP1FcKlIh9h4Zb0tJKswYs3S92E=";
+    hash = "sha256-Q4HUly78liI0OfmD9llR+00qUKE+mioeNE0TIypCB9k=";
   };
 
-  # Prevent the app from copying the RO flag of files from /nix/store
   postPatch = ''
-    substituteInPlace src/interface_to_shell_theme.py \
-      --replace-fail 'shutil.copy2' 'shutil.copyfile'
-
     substituteInPlace src/window.py \
-      --replace-fail 'shutil.copy' 'shutil.copyfile'
+      --replace-fail 'shutil.copy(' 'shutil.copyfile('
   '';
 
   strictDeps = true;
@@ -59,6 +56,7 @@ python3Packages.buildPythonApplication {
   buildInputs = [
     libadwaita
     gtk4
+    libportal
   ];
 
   dontWrapGApps = true;
