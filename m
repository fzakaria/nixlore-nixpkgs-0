From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] rednotebook: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:14 +0000
Message-ID: <529310.patch.773eba567b92@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/773eba567b92ca6611135fcf7d6858e74fe91562
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/rednotebook/default.nix           | 62 -------------------
 pkgs/by-name/re/rednotebook/package.nix       | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/editors/rednotebook/default.nix
 create mode 100644 pkgs/by-name/re/rednotebook/package.nix

diff --git a/pkgs/applications/editors/rednotebook/default.nix b/pkgs/applications/editors/rednotebook/default.nix
deleted file mode 100644
index 98a14bbca26d..000000000000
--- a/pkgs/applications/editors/rednotebook/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  gdk-pixbuf,
-  glib,
-  gobject-introspection,
-  gtk3,
-  gtksourceview,
-  pango,
-  webkitgtk_4_1,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "rednotebook";
-  version = "2.42";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jendrikseipp";
-    repo = "rednotebook";
-    tag = "v${finalAttrs.version}";
-    sha256 = "sha256-4e3LvBVrhqzNja9kOZ5xJVYvwjGkKNvIuXou4YfD6w4=";
-  };
-
-  # We have not packaged tests.
-  doCheck = false;
-
-  nativeBuildInputs = [ gobject-introspection ];
-
-  build-system = with python3Packages; [ setuptools ];
-
-  propagatedBuildInputs = [
-    gdk-pixbuf
-    glib
-    gtk3
-    gtksourceview
-    pango
-    webkitgtk_4_1
-  ]
-  ++ (with python3Packages; [
-    pygobject3
-    pyyaml
-  ]);
-
-  makeWrapperArgs = [
-    "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
-    "--prefix XDG_DATA_DIRS : $out/share"
-    "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
-  ];
-
-  pythonImportsCheck = [ "rednotebook" ];
-
-  meta = {
-    homepage = "https://rednotebook.sourceforge.io/";
-    changelog = "https://github.com/jendrikseipp/rednotebook/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    description = "Modern journal that includes a calendar navigation, customizable templates, export functionality and word clouds";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    mainProgram = "rednotebook";
-  };
-})
diff --git a/pkgs/by-name/re/rednotebook/package.nix b/pkgs/by-name/re/rednotebook/package.nix
new file mode 100644
index 000000000000..98a14bbca26d
--- /dev/null
+++ b/pkgs/by-name/re/rednotebook/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  gobject-introspection,
+  gtk3,
+  gtksourceview,
+  pango,
+  webkitgtk_4_1,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rednotebook";
+  version = "2.42";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jendrikseipp";
+    repo = "rednotebook";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-4e3LvBVrhqzNja9kOZ5xJVYvwjGkKNvIuXou4YfD6w4=";
+  };
+
+  # We have not packaged tests.
+  doCheck = false;
+
+  nativeBuildInputs = [ gobject-introspection ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  propagatedBuildInputs = [
+    gdk-pixbuf
+    glib
+    gtk3
+    gtksourceview
+    pango
+    webkitgtk_4_1
+  ]
+  ++ (with python3Packages; [
+    pygobject3
+    pyyaml
+  ]);
+
+  makeWrapperArgs = [
+    "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
+    "--prefix XDG_DATA_DIRS : $out/share"
+    "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
+  ];
+
+  pythonImportsCheck = [ "rednotebook" ];
+
+  meta = {
+    homepage = "https://rednotebook.sourceforge.io/";
+    changelog = "https://github.com/jendrikseipp/rednotebook/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Modern journal that includes a calendar navigation, customizable templates, export functionality and word clouds";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    mainProgram = "rednotebook";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5ccebe79d5e..dd8f9f157605 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9656,8 +9656,6 @@ with pkgs;
     withXineBackend = true;
   };
 
-  rednotebook = callPackage ../applications/editors/rednotebook { };
-
   ringboard-wayland = callPackage ../by-name/ri/ringboard/package.nix { displayServer = "wayland"; };
 
   ripcord =
