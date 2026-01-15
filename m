From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formiko: migrate to by-name, switch to PEP 517, and update GTK deps
Date: Thu, 15 Jan 2026 15:22:28 +0000
Message-ID: <480394.patch.8040d2213e1c@nixpkgs.nixlore.dev>
In-Reply-To: <480394@nixpkgs.nixlore.dev>
References: <480394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480394/commits/8040d2213e1cc6d674ac21b33af772070bf105c1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move formiko to pkgs/by-name and modernize its Python and GTK
packaging.

Changes:
- enable PEP 517 with `pyproject = true`
- add explicit `build-system = [ python3Packages.setuptools ]`
- switch to python3Packages.buildPythonApplication
- move pygobject3 to `dependencies`
- replace gtksourceview (GTKSourceView 3) with gtksourceview4
- use explicit python3Packages.* references
- replace deprecated sha256 with hash
- remove manual wiring from all-packages.nix

This brings formiko in line with current by-name, PEP 517, and GTK
packaging conventions.
---
 pkgs/applications/editors/formiko/default.nix | 53 -----------------
 pkgs/by-name/fo/formiko/package.nix           | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 --
 3 files changed, 59 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/editors/formiko/default.nix
 create mode 100644 pkgs/by-name/fo/formiko/package.nix

diff --git a/pkgs/applications/editors/formiko/default.nix b/pkgs/applications/editors/formiko/default.nix
deleted file mode 100644
index d2f0fc1791b6..000000000000
--- a/pkgs/applications/editors/formiko/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  wrapGAppsHook3,
-  gobject-introspection,
-  gtk3,
-  docutils,
-  gtksourceview,
-  gtkspell3,
-  librsvg,
-  pygobject3,
-  webkitgtk_4_1,
-}:
-
-buildPythonApplication (finalAttrs: {
-  pname = "formiko";
-  version = "1.5.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ondratu";
-    repo = "formiko";
-    tag = finalAttrs.version;
-    sha256 = "sha256-slfpkckCvxHJ/jlBP7QAhzaf9TAcS6biDQBZcBTyTKI=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-    gtk3
-  ];
-  propagatedBuildInputs = [
-    docutils
-    gobject-introspection
-    gtk3
-    gtksourceview
-    gtkspell3
-    librsvg
-    pygobject3
-    webkitgtk_4_1
-  ];
-
-  # Needs a display
-  doCheck = false;
-
-  meta = {
-    description = "reStructuredText editor and live previewer";
-    homepage = "https://github.com/ondratu/formiko";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/fo/formiko/package.nix b/pkgs/by-name/fo/formiko/package.nix
new file mode 100644
index 000000000000..cc639774d6ce
--- /dev/null
+++ b/pkgs/by-name/fo/formiko/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gobject-introspection,
+  gtk3,
+  gtksourceview4,
+  gtkspell3,
+  librsvg,
+  webkitgtk_4_1,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "formiko";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ondratu";
+    repo = "formiko";
+    tag = finalAttrs.version;
+    hash = "sha256-slfpkckCvxHJ/jlBP7QAhzaf9TAcS6biDQBZcBTyTKI=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+    gtk3
+  ];
+
+  buildInputs = [
+    gobject-introspection
+    gtk3
+    gtksourceview4
+    gtkspell3
+    librsvg
+    webkitgtk_4_1
+  ];
+
+  dependencies = [
+    python3Packages.pygobject3
+    python3Packages.docutils
+  ];
+
+  # Needs a display
+  doCheck = false;
+
+  meta = {
+    description = "reStructuredText editor and live previewer";
+    homepage = "https://github.com/ondratu/formiko";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aacd720403d5..5cca5121f4cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9498,12 +9498,6 @@ with pkgs;
     pname = "floorp-bin";
   };
 
-  formiko =
-    with python3Packages;
-    callPackage ../applications/editors/formiko {
-      inherit buildPythonApplication;
-    };
-
   inherit
     ({
       freeoffice = callPackage ../applications/office/softmaker/freeoffice.nix { };
