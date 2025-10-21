From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] patchance: move to by-name/
Date: Tue, 21 Oct 2025 00:10:34 +0000
Message-ID: <454032.patch.73e26854d1ed@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/73e26854d1ed03f2df5bf12bb32aa6f072136570
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/patchance/default.nix | 65 -------------------
 pkgs/by-name/pa/patchance/package.nix         | 64 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 64 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/audio/patchance/default.nix
 create mode 100644 pkgs/by-name/pa/patchance/package.nix

diff --git a/pkgs/applications/audio/patchance/default.nix b/pkgs/applications/audio/patchance/default.nix
deleted file mode 100644
index c527bc7037c2..000000000000
--- a/pkgs/applications/audio/patchance/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  fetchurl,
-  buildPythonApplication,
-  libjack2,
-  pyqt5,
-  qt5,
-  which,
-  bash,
-}:
-
-buildPythonApplication rec {
-  pname = "patchance";
-  version = "1.1.0";
-
-  src = fetchurl {
-    url = "https://github.com/Houston4444/Patchance/releases/download/v${version}/Patchance-${version}-source.tar.gz";
-    sha256 = "sha256-wlkEKkPH2C/y7TQicIVycWbtLUdX2hICcUWi7nFN51w=";
-  };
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
-  propagatedBuildInputs = [ pyqt5 ];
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
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  postFixup = ''
-    wrapPythonProgramsIn "$out/share/patchance/src" "$out $pythonPath"
-    for file in $out/bin/*; do
-      wrapQtApp "$file"
-    done
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/Houston4444/Patchance";
-    description = "JACK Patchbay GUI";
-    mainProgram = "patchance";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/pa/patchance/package.nix b/pkgs/by-name/pa/patchance/package.nix
new file mode 100644
index 000000000000..dbe985fd808f
--- /dev/null
+++ b/pkgs/by-name/pa/patchance/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchurl,
+  python3Packages,
+  libjack2,
+  qt5,
+  which,
+  bash,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "patchance";
+  version = "1.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/Houston4444/Patchance/releases/download/v${version}/Patchance-${version}-source.tar.gz";
+    hash = "sha256-wlkEKkPH2C/y7TQicIVycWbtLUdX2hICcUWi7nFN51w=";
+  };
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
+  propagatedBuildInputs = [ python3Packages.pyqt5 ];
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
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  postFixup = ''
+    wrapPythonProgramsIn "$out/share/patchance/src" "$out $pythonPath"
+    for file in $out/bin/*; do
+      wrapQtApp "$file"
+    done
+  '';
+
+  meta = {
+    homepage = "https://github.com/Houston4444/Patchance";
+    description = "JACK Patchbay GUI";
+    mainProgram = "patchance";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ orivej ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f5ec60f0304..b82f42e5eb62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3747,8 +3747,6 @@ with pkgs;
 
   patch = gnupatch;
 
-  patchance = python3Packages.callPackage ../applications/audio/patchance { };
-
   pcscliteWithPolkit = pcsclite.override {
     pname = "pcsclite-with-polkit";
     polkitSupport = true;
