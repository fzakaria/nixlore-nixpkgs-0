From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicad: use wxwidgets_3_3
Date: Wed, 14 Oct 2026 09:34:21 +0000
Message-ID: <573953.patch.36bed62edb66@nixpkgs.nixlore.dev>
In-Reply-To: <573953@nixpkgs.nixlore.dev>
References: <573953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573953/commits/36bed62edb665f67faaa93124343daa5ddab82fc
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix | 2 +-
 pkgs/by-name/in/interactive-html-bom/package.nix           | 2 +-
 pkgs/by-name/ki/kicad/package.nix                          | 6 +++---
 pkgs/by-name/ki/kikit/package.nix                          | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
index 96fcc2a244c4..b67b76e188a0 100644
--- a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = [
     python3Packages.jsonschema
-    python3Packages.wxpython
+    python3Packages.wxpython_4_3
     python3Packages.kicad
   ];
 
diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index bc731e96a825..22621bbdf098 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = [
     python3Packages.jsonschema
-    python3Packages.wxpython
+    python3Packages.wxpython_4_3
     python3Packages.kicad
   ];
 
diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index e9fe9c2ea104..955111787725 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -12,7 +12,7 @@
   adwaita-icon-theme,
   dconf,
   gtk3,
-  wxwidgets_3_2,
+  wxwidgets_3_3,
   librsvg,
   cups,
   gsettings-desktop-schemas,
@@ -134,9 +134,9 @@ let
     else
       versionsImport.${baseName}.libVersion.version;
 
-  wxGTK = wxwidgets_3_2;
+  wxGTK = wxwidgets_3_3;
   python = python3;
-  wxPython = python.pkgs.wxpython;
+  wxPython = python.pkgs.wxpython_4_3;
   addonPath = "addon.zip";
   addonsDrvs = map (pkg: pkg.override { inherit addonPath python3; }) addons;
 
diff --git a/pkgs/by-name/ki/kikit/package.nix b/pkgs/by-name/ki/kikit/package.nix
index 03a08c31ad8f..11ea62e94df7 100644
--- a/pkgs/by-name/ki/kikit/package.nix
+++ b/pkgs/by-name/ki/kikit/package.nix
@@ -1 +1 @@
-{ python3 }: (python3.pkgs.callPackage ./default.nix { })
+{ python3 }: (python3.pkgs.callPackage ./default.nix { wxpython = python3.pkgs.wxpython_4_3; })
