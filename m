From: "Achmad Fathoni" <fathoni.id@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: install missing pygimp.interp for plugins
Date: Sat, 27 Jun 2026 12:38:54 +0000
Message-ID: <536022.patch.d3bfc9bf2a1a@nixpkgs.nixlore.dev>
In-Reply-To: <536022@nixpkgs.nixlore.dev>
References: <536022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536022/commits/d3bfc9bf2a1a25ab824a37a7f33bdbea565cb01a
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix   | 19 +++++++++++--------
 .../gimp/hardcode-plugin-interpreters.patch   |  8 --------
 2 files changed, 11 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 59d035b32d97..a2d2b0635ee3 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -104,14 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
       cc_version = stdenv.cc.cc.name;
     })
 
-    # Use absolute paths instead of relying on PATH
-    # to make sure plug-ins are loaded by the correct interpreter.
-    # TODO: This now only appears to be used on Windows.
-    (replaceVars ./hardcode-plugin-interpreters.patch {
-      python_interpreter = python.interpreter;
-      PYTHON_EXE = null;
-    })
-
     # D-Bus configuration is not available in the build sandbox
     # so we need to pick up the one from the package.
     (replaceVars ./tests-dbus-conf.patch {
@@ -302,6 +294,17 @@ stdenv.mkDerivation (finalAttrs: {
     export XDG_DATA_DIRS="${glib.getSchemaDataDirPath gtk3}:${adwaita-icon-theme}/share:$XDG_DATA_DIRS"
   '';
 
+  # pygimp.interp not installed by Meson on Linux (only Windows/macOS).
+  # Without it, GIMP falls back to /usr/bin/env python3 for third-party
+  # Python plugins, which lacks pygobject3/gi.
+  postInstall = ''
+        mkdir -p "$out/lib/gimp/3.0/interpreters"
+        cat > "$out/lib/gimp/3.0/interpreters/pygimp.interp" <<EOF
+    python3=${python}/bin/python3
+    :Python:E::py::${python}/bin/python3:
+    EOF
+  '';
+
   preFixup = ''
     gappsWrapperArgs+=(--prefix PATH : "${
       lib.makeBinPath [
diff --git a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch b/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
deleted file mode 100644
index 6a0ec0af6262..000000000000
--- a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/plug-ins/python/pygimp.interp.in
-+++ b/plug-ins/python/pygimp.interp.in
-@@ -2,4 +2,4 @@ python=@PYTHON_EXE@
- python3=@PYTHON_EXE@
- /usr/bin/python=@PYTHON_EXE@
- /usr/bin/python3=@PYTHON_EXE@
--:Python:E::py::python3:
-+:Python:E::py::@python_interpreter@:
