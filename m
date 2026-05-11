From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/43] rednotebook: migrate to by-name
Date: Mon, 11 May 2026 22:16:03 +0000
Message-ID: <519173.patch.e43018153892@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/e430181538924edb6ebcada02c5c09e1a1435f2e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/rednotebook/default.nix           | 63 -------------------
 pkgs/by-name/re/rednotebook/package.nix       | 60 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/editors/rednotebook/default.nix
 create mode 100644 pkgs/by-name/re/rednotebook/package.nix

diff --git a/pkgs/applications/editors/rednotebook/default.nix b/pkgs/applications/editors/rednotebook/default.nix
deleted file mode 100644
index 535adc0dc200..000000000000
--- a/pkgs/applications/editors/rednotebook/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  gdk-pixbuf,
-  glib,
-  gobject-introspection,
-  gtk3,
-  gtksourceview,
-  pango,
-  webkitgtk_4_1,
-  pygobject3,
-  pyyaml,
-  setuptools,
-}:
-
-buildPythonApplication (finalAttrs: {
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
-  build-system = [ setuptools ];
-
-  propagatedBuildInputs = [
-    gdk-pixbuf
-    glib
-    gtk3
-    gtksourceview
-    pango
-    webkitgtk_4_1
-    pygobject3
-    pyyaml
-  ];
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
index 000000000000..64a5a57547d6
--- /dev/null
+++ b/pkgs/by-name/re/rednotebook/package.nix
@@ -0,0 +1,60 @@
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
+  build-system = [ python3Packages.setuptools ];
+
+  propagatedBuildInputs = [
+    gdk-pixbuf
+    glib
+    gtk3
+    gtksourceview
+    pango
+    webkitgtk_4_1
+    python3Packages.pygobject3
+    python3Packages.pyyaml
+  ];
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
index 5436d3965c68..1aefbe5cad1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9945,8 +9945,6 @@ with pkgs;
     withXineBackend = true;
   };
 
-  rednotebook = python3Packages.callPackage ../applications/editors/rednotebook { };
-
   retroshare = libsForQt5.callPackage ../applications/networking/p2p/retroshare { };
 
   rgp = libsForQt5.callPackage ../development/tools/rgp { };
