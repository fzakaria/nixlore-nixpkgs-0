From: "VojtechStep" <vojtechstepancik@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] raysession: 0.14.4 -> 0.18.0
Date: Sun, 15 Mar 2026 14:03:53 +0000
Message-ID: <500079.patch.ab0a9d6619be@nixpkgs.nixlore.dev>
In-Reply-To: <500079@nixpkgs.nixlore.dev>
References: <500079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500079/commits/ab0a9d6619be86418f4e5caa7d79d67ed3ee7141
X-GitHub-Login: VojtechStep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raysession/package.nix | 61 ++++++++++++++++----------
 1 file changed, 37 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ra/raysession/package.nix b/pkgs/by-name/ra/raysession/package.nix
index fc312e247167..69a3400aaa84 100644
--- a/pkgs/by-name/ra/raysession/package.nix
+++ b/pkgs/by-name/ra/raysession/package.nix
@@ -1,58 +1,70 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   python3Packages,
-  libjack2,
   which,
   bash,
-  qt5,
+  qt6,
+  coreutils,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "raysession";
-  version = "0.14.4";
+  version = "0.18.0";
 
-  src = fetchurl {
-    url = "https://github.com/Houston4444/RaySession/releases/download/v${finalAttrs.version}/RaySession-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-cr9kqZdqY6Wq+RkzwYxNrb/PLFREKUgWeVNILVUkc7A=";
+  src = fetchFromGitHub {
+    owner = "Houston4444";
+    repo = "RaySession";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YCQl7PEmkC68WkoOpUX4TrsCAm+jJyONakZp+VSKjts=";
+    fetchSubmodules = true;
   };
 
   postPatch = ''
     # Fix installation path of xdg schemas.
-    substituteInPlace Makefile --replace '$(DESTDIR)/' '$(DESTDIR)$(PREFIX)/'
-    # Do not wrap an importable module with a shell script.
+    substituteInPlace Makefile --replace-fail '$(DESTDIR)/' '$(DESTDIR)$(PREFIX)/'
+    # Fix the python3 invocation in the completions
+    substituteInPlace src/completion/ray_completion.sh \
+      --replace-fail python3 ${lib.getExe python3Packages.python}
+
+    # Mark importable modules as non-executable as to not binwrap them
+    chmod -x src/control/ray_control.py
     chmod -x src/daemon/desktops_memory.py
-    chmod -x src/clients/jackpatch/main_loop.py
+    chmod -x src/daemon/ray_daemon.py
+    chmod -x src/gui/raysession.py
+    chmod -x src/patchbay_daemon/patchbay_daemon.py
   '';
 
   pyproject = false;
 
   nativeBuildInputs = [
-    python3Packages.pyqt5 # pyuic5 and pyrcc5 to build resources.
-    qt5.qttools # lrelease to build translations.
-    which # which to find lrelease.
-    qt5.wrapQtAppsHook
+    python3Packages.pyqt6 # pyuic6 and rcc to build resources.
+    qt6.qttools # lrelease to build translations.
+    which # which to find lrelease
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
-    libjack2
     bash
+    coreutils # Some shebangs use "env -S"
   ];
-  dependencies = [
-    python3Packages.pyliblo3
-    python3Packages.pyqt5
+
+  dependencies = with python3Packages; [
+    pyqt6
+    qtpy
+    pyliblo3
+    jack-client
   ];
 
   dontWrapQtApps = true; # The program is a python script.
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  makeWrapperArgs = [
-    "--suffix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [ libjack2 ])
+  makeFlags = [
+    "RCC=${qt6.qtbase}/libexec/rcc"
   ];
 
+  strictDeps = true;
+
   postFixup = ''
     wrapPythonProgramsIn "$out/share/raysession/src" "$out ''${pythonPath[*]}"
     for file in $out/bin/*; do
@@ -64,7 +76,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/Houston4444/RaySession";
     description = "Session manager for Linux musical programs";
     license = lib.licenses.gpl2;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ vojtechstep ];
     platforms = lib.platforms.linux;
+    mainProgram = "raysession";
   };
 })
