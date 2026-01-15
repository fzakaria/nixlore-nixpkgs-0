From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gscrabble: migrate to by-name, update to 1.6+ordissimo1, switch to python3Packages.buildPythonApplication
Date: Thu, 15 Jan 2026 17:03:28 +0000
Message-ID: <480420.patch.db1263863363@nixpkgs.nixlore.dev>
In-Reply-To: <480420@nixpkgs.nixlore.dev>
References: <480420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480420/commits/db1263863363869ff4fea4ae1ae5feecba0fc220
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves gscrabble from pkgs/games to pkgs/by-name and updates the
package to the Ordissimo-maintained 1.6+ordissimo1 release, which is the
only version with a complete data layout and working runtime behavior.

Changes:
- Migrate to pkgs/by-name/gs/gscrabble
- Switch source to ThierryHFR/gscrabble tag 1.6+ordissimo1
- Replace buildPythonApplication with python3Packages.buildPythonApplication
- Use format = "other" since upstream is not setuptools/PEP517 based
- Install full upstream tree into $out/share/GScrabble
- Add gst-python and pygobject3 via python3Packages
- Switch from GTK3 to GTK4 to match the Ordissimo fork
- Remove broken = true; the Ordissimo version runs correctly

The previous upstream snapshot (RaaH/gscrabble) was incomplete and
missing required data files, causing runtime failures. The Ordissimo
release includes the full set of modules, data files, and GTK4
integration.
---
 pkgs/by-name/gs/gscrabble/package.nix | 70 +++++++++++++++++++++++++++
 pkgs/games/gscrabble/default.nix      | 64 ------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 70 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/gs/gscrabble/package.nix
 delete mode 100644 pkgs/games/gscrabble/default.nix

diff --git a/pkgs/by-name/gs/gscrabble/package.nix b/pkgs/by-name/gs/gscrabble/package.nix
new file mode 100644
index 000000000000..fd7073304253
--- /dev/null
+++ b/pkgs/by-name/gs/gscrabble/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gtk4,
+  wrapGAppsHook3,
+  gst_all_1,
+  gobject-introspection,
+  adwaita-icon-theme,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "gscrabble";
+  version = "1.6";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "ThierryHFR";
+    repo = "gscrabble";
+    tag = "1.6+ordissimo1";
+    hash = "sha256-4xFwpmWFamMUbzesp0wLTw/jh4h201wI/a7TWqfao+k=";
+  };
+
+  doCheck = false;
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = with gst_all_1; [
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gst-plugins-bad
+    adwaita-icon-theme
+    gtk4
+  ];
+
+  dependencies = [
+    python3Packages.gst-python
+    python3Packages.pygobject3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/GScrabble
+    cp -r * $out/share/GScrabble/
+
+    mkdir -p $out/bin
+    install -m755 gscrabble $out/bin/gscrabble
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$out/share/GScrabble/modules"
+      )
+  '';
+
+  meta = {
+    description = "Golden Scrabble crossword puzzle game";
+    homepage = "https://github.com/ThierryHFR/gscrabble/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
deleted file mode 100644
index fe4a5a0b8dd4..000000000000
--- a/pkgs/games/gscrabble/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  gtk3,
-  wrapGAppsHook3,
-  gst_all_1,
-  gobject-introspection,
-  gst-python,
-  pygobject3,
-  adwaita-icon-theme,
-}:
-
-buildPythonApplication {
-  pname = "gscrabble";
-  version = "unstable-2020-04-21";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "RaaH";
-    repo = "gscrabble";
-    rev = "aba37f062a6b183dcc084c453f395af1dc437ec8";
-    sha256 = "sha256-rYpPHgOlPRnlA+Nkvo/J+/8/vl24/Ssk55fTq9oNCz4=";
-  };
-
-  doCheck = false;
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = with gst_all_1; [
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
-    gst-plugins-bad
-    adwaita-icon-theme
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    gst-python
-    pygobject3
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PYTHONPATH : "$out/share/GScrabble/modules"
-      )
-  '';
-
-  meta = {
-    # Fails to build, probably incompatible with latest Python
-    # error: Multiple top-level packages discovered in a flat-layout
-    # https://github.com/RaaH/gscrabble/issues/13
-    broken = true;
-    description = "Golden Scrabble crossword puzzle game";
-    homepage = "https://github.com/RaaH/gscrabble/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ onny ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fcb0af327c8..1fbc566983a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12455,8 +12455,6 @@ with pkgs;
 
   freeciv_gtk = freeciv;
 
-  gscrabble = python3Packages.callPackage ../games/gscrabble { };
-
   ibmcloud-cli = callPackage ../tools/admin/ibmcloud-cli { stdenv = stdenvNoCC; };
 
   # used as base package for iortcw forks
