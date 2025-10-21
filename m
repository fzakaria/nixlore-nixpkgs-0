From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] raysession: move to by-name/
Date: Tue, 21 Oct 2025 00:10:35 +0000
Message-ID: <454032.patch.83581bafc24c@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/83581bafc24ce2b89926f1630220a9ed960ba3da
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/raysession/default.nix | 72 -------------------
 pkgs/by-name/ra/raysession/package.nix        | 70 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 70 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/audio/raysession/default.nix
 create mode 100644 pkgs/by-name/ra/raysession/package.nix

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
deleted file mode 100644
index ad6ae6e03dd9..000000000000
--- a/pkgs/applications/audio/raysession/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  fetchurl,
-  buildPythonApplication,
-  libjack2,
-  pyliblo3,
-  pyqt5,
-  which,
-  bash,
-  qt5,
-}:
-
-buildPythonApplication rec {
-  pname = "raysession";
-  version = "0.14.4";
-
-  src = fetchurl {
-    url = "https://github.com/Houston4444/RaySession/releases/download/v${version}/RaySession-${version}-source.tar.gz";
-    sha256 = "sha256-cr9kqZdqY6Wq+RkzwYxNrb/PLFREKUgWeVNILVUkc7A=";
-  };
-
-  postPatch = ''
-    # Fix installation path of xdg schemas.
-    substituteInPlace Makefile --replace '$(DESTDIR)/' '$(DESTDIR)$(PREFIX)/'
-    # Do not wrap an importable module with a shell script.
-    chmod -x src/daemon/desktops_memory.py
-    chmod -x src/clients/jackpatch/main_loop.py
-  '';
-
-  format = "other";
-
-  nativeBuildInputs = [
-    pyqt5 # pyuic5 and pyrcc5 to build resources.
-    qt5.qttools # lrelease to build translations.
-    which # which to find lrelease.
-    qt5.wrapQtAppsHook
-  ];
-  buildInputs = [
-    libjack2
-    bash
-  ];
-  dependencies = [
-    pyliblo3
-    pyqt5
-  ];
-
-  dontWrapQtApps = true; # The program is a python script.
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  makeWrapperArgs = [
-    "--suffix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [ libjack2 ])
-  ];
-
-  postFixup = ''
-    wrapPythonProgramsIn "$out/share/raysession/src" "$out $pythonPath"
-    for file in $out/bin/*; do
-      wrapQtApp "$file"
-    done
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/Houston4444/RaySession";
-    description = "Session manager for Linux musical programs";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ra/raysession/package.nix b/pkgs/by-name/ra/raysession/package.nix
new file mode 100644
index 000000000000..27cfceef16e6
--- /dev/null
+++ b/pkgs/by-name/ra/raysession/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchurl,
+  python3Packages,
+  libjack2,
+  which,
+  bash,
+  qt5,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "raysession";
+  version = "0.14.4";
+
+  src = fetchurl {
+    url = "https://github.com/Houston4444/RaySession/releases/download/v${version}/RaySession-${version}-source.tar.gz";
+    hash = "sha256-cr9kqZdqY6Wq+RkzwYxNrb/PLFREKUgWeVNILVUkc7A=";
+  };
+
+  postPatch = ''
+    # Fix installation path of xdg schemas.
+    substituteInPlace Makefile --replace '$(DESTDIR)/' '$(DESTDIR)$(PREFIX)/'
+    # Do not wrap an importable module with a shell script.
+    chmod -x src/daemon/desktops_memory.py
+    chmod -x src/clients/jackpatch/main_loop.py
+  '';
+
+  format = "other";
+
+  nativeBuildInputs = [
+    python3Packages.pyqt5 # pyuic5 and pyrcc5 to build resources.
+    qt5.qttools # lrelease to build translations.
+    which # which to find lrelease.
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libjack2
+    bash
+  ];
+  dependencies = [
+    python3Packages.pyliblo3
+    python3Packages.pyqt5
+  ];
+
+  dontWrapQtApps = true; # The program is a python script.
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  makeWrapperArgs = [
+    "--suffix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ libjack2 ])
+  ];
+
+  postFixup = ''
+    wrapPythonProgramsIn "$out/share/raysession/src" "$out $pythonPath"
+    for file in $out/bin/*; do
+      wrapQtApp "$file"
+    done
+  '';
+
+  meta = {
+    homepage = "https://github.com/Houston4444/RaySession";
+    description = "Session manager for Linux musical programs";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ orivej ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b82f42e5eb62..85c68d5e51e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3847,8 +3847,6 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
-  raysession = python3Packages.callPackage ../applications/audio/raysession { };
-
   remarshal = with python3Packages; toPythonApplication remarshal;
 
   riseup-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
