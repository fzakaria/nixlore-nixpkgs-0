From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] orca: Enable integration tests
Date: Sun, 12 Jul 2026 19:43:41 +0000
Message-ID: <541162.patch.a064748b12bf@nixpkgs.nixlore.dev>
In-Reply-To: <541162@nixpkgs.nixlore.dev>
References: <541162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541162/commits/a064748b12bf5ca54cd1bc73912e5e7bcd225b98
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index a2a7c926349e..15348fc42f5e 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -26,6 +26,15 @@
   brltty,
   liblouis,
   gst_all_1,
+  vte,
+  xvfb,
+  less,
+  nano,
+  vim,
+  ncurses,
+  glibcLocales,
+  makeFontsConf,
+  dejavu_fonts,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -93,9 +102,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3.pkgs; [
     pytest
+    dbus
+    xvfb
+    less
+    nano
+    vim
+    ncurses # For clear
   ];
 
   checkInputs = with python3.pkgs; [
+    vte
     pytest-mock
   ];
 
@@ -103,11 +119,23 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "-Dmathcat=false"
   ];
 
+  mesonCheckFlags = [
+    "-v"
+  ];
+
   # Help GI find typelibs during Meson's configure step in cross builds
   preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
     export GI_TYPELIB_PATH=${buildPackages.gtk3}/lib/girepository-1.0''${GI_TYPELIB_PATH:+:$GI_TYPELIB_PATH}
   '';
 
+  preCheck = ''
+    export LOCALE_ARCHIVE=${glibcLocales}/lib/locale/locale-archive
+    # Silence fontconfig warnings about missing config during tests
+    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [
+      # Tests require DejaVu Sans Mono
+      dejavu_fonts
+    ]; }}
+    export XDG_CACHE_HOME=$(mktemp -d)
   # `buildPythonPackage` uses `installCheckPhase` and leaves `checkPhase`
   # empty. It renames `doCheck` from its arguments, but not `checkPhase`.
   # See: https://github.com/NixOS/nixpkgs/issues/47390
