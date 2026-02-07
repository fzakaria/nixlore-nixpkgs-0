From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixel2svg: move to by-name
Date: Sat, 07 Feb 2026 11:24:45 +0000
Message-ID: <487923.patch.06aed2f08e96@nixpkgs.nixlore.dev>
In-Reply-To: <487923@nixpkgs.nixlore.dev>
References: <487923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487923/commits/06aed2f08e9674020fe52f352016baf1995e3b3c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixel2svg/package.nix     | 34 +++++++++++++++++++++
 pkgs/tools/graphics/pixel2svg/default.nix | 36 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 34 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/pi/pixel2svg/package.nix
 delete mode 100644 pkgs/tools/graphics/pixel2svg/default.nix

diff --git a/pkgs/by-name/pi/pixel2svg/package.nix b/pkgs/by-name/pi/pixel2svg/package.nix
new file mode 100644
index 000000000000..1010fb369d7d
--- /dev/null
+++ b/pkgs/by-name/pi/pixel2svg/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchurl,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pixel2svg";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchurl {
+    url = "https://static.florian-berger.de/pixel2svg-${finalAttrs.version}.zip";
+    hash = "sha256-aqcTTmZKcdRdVd8GGz5cuaQ4gjPapVJNtiiZu22TZgQ=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    pillow
+    svgwrite
+  ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    homepage = "https://florian-berger.de/en/software/pixel2svg/";
+    description = "Converts pixel art to SVG - pixel by pixel";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ annaaurora ];
+    mainProgram = "pixel2svg.py";
+  };
+})
diff --git a/pkgs/tools/graphics/pixel2svg/default.nix b/pkgs/tools/graphics/pixel2svg/default.nix
deleted file mode 100644
index 0fa3ec233927..000000000000
--- a/pkgs/tools/graphics/pixel2svg/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchurl,
-  pillow,
-  svgwrite,
-  versionCheckHook,
-}:
-
-buildPythonApplication (finalAttrs: {
-  pname = "pixel2svg";
-  version = "0.3.0";
-  pyproject = true;
-
-  src = fetchurl {
-    url = "https://static.florian-berger.de/pixel2svg-${finalAttrs.version}.zip";
-    hash = "sha256-aqcTTmZKcdRdVd8GGz5cuaQ4gjPapVJNtiiZu22TZgQ=";
-  };
-
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies = with python3Packages; [
-    pillow
-    svgwrite
-  ];
-
-  nativeCheckInputs = [ versionCheckHook ];
-
-  meta = {
-    homepage = "https://florian-berger.de/en/software/pixel2svg/";
-    description = "Converts pixel art to SVG - pixel by pixel";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ annaaurora ];
-    mainProgram = "pixel2svg.py";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6672535c34f7..2448c3d89ca7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10165,8 +10165,6 @@ with pkgs;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
-  pixel2svg = python311Packages.callPackage ../tools/graphics/pixel2svg { };
-
   inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
     apptainer
     singularity
