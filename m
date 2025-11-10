From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamback: move to pkgs/by-name and modernize packaging
Date: Mon, 10 Nov 2025 22:04:11 +0000
Message-ID: <460487.patch.f859b0fde310@nixpkgs.nixlore.dev>
In-Reply-To: <460487@nixpkgs.nixlore.dev>
References: <460487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460487/commits/f859b0fde310618db0754d5f7c3af882a0e84a38
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Relocated from pkgs/tools/games/steamback/default.nix to pkgs/by-name/st/steamback/package.nix
- Switched to python3Packages.buildPythonApplication for consistency
- Applied `with python3Packages` to build-system, buildInputs, and dependencies
- Deduplicated pillow by moving it into dependencies
- Updated pythonRelaxDeps to lowercase "pillow"
- Removed steamback entry from all-packages.nix (no longer needed with by-name)
---
 pkgs/by-name/st/steamback/package.nix  | 61 +++++++++++++++++++++
 pkgs/tools/games/steamback/default.nix | 73 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 61 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/st/steamback/package.nix
 delete mode 100644 pkgs/tools/games/steamback/default.nix

diff --git a/pkgs/by-name/st/steamback/package.nix b/pkgs/by-name/st/steamback/package.nix
new file mode 100644
index 000000000000..612c8f2fff66
--- /dev/null
+++ b/pkgs/by-name/st/steamback/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "steamback";
+  version = "0.3.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hvMPSxIfwwQqo80JCpYhcbVY4kXs5jWtjjafVSMrw6o=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    psutil
+    async-tkinter-loop
+    timeago
+    platformdirs
+    sv-ttk
+    pillow
+  ];
+
+  pythonRelaxDeps = [
+    "async-tkinter-loop"
+    "platformdirs"
+    "Pillow"
+    "psutil"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    $out/bin/steamback --help
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "steamback"
+    "steamback.gui"
+    "steamback.test"
+    "steamback.util"
+  ];
+
+  meta = {
+    description = "Decky plugin to add versioned save-game snapshots to Steam-cloud enabled games";
+    mainProgram = "steamback";
+    homepage = "https://github.com/geeksville/steamback";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ AngryAnt ];
+  };
+}
diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
deleted file mode 100644
index 05f77f0e65a6..000000000000
--- a/pkgs/tools/games/steamback/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  setuptools,
-  setuptools-scm,
-  wheel,
-  pillow,
-  psutil,
-  async-tkinter-loop,
-  timeago,
-  platformdirs,
-  sv-ttk,
-}:
-
-buildPythonApplication rec {
-  pname = "steamback";
-  version = "0.3.6";
-  format = "pyproject";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hvMPSxIfwwQqo80JCpYhcbVY4kXs5jWtjjafVSMrw6o=";
-  };
-
-  build-system = [
-    setuptools-scm
-    wheel
-  ];
-
-  buildInputs = [
-    setuptools
-    pillow
-  ];
-
-  dependencies = [
-    psutil
-    async-tkinter-loop
-    timeago
-    platformdirs
-    sv-ttk
-  ];
-
-  pythonRelaxDeps = [
-    "async-tkinter-loop"
-    "platformdirs"
-    "Pillow"
-    "psutil"
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    $out/bin/steamback --help
-
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [
-    "steamback"
-    "steamback.gui"
-    "steamback.test"
-    "steamback.util"
-  ];
-
-  meta = {
-    description = "Decky plugin to add versioned save-game snapshots to Steam-cloud enabled games";
-    mainProgram = "steamback";
-    homepage = "https://github.com/geeksville/steamback";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ AngryAnt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aee55e644d31..2d62d151f8a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13185,8 +13185,6 @@ with pkgs;
   steam-run = steam.run;
   steam-run-free = steam.run-free;
 
-  steamback = python3.pkgs.callPackage ../tools/games/steamback { };
-
   protontricks = python3Packages.callPackage ../tools/package-management/protontricks {
     steam-run = steam-run-free;
     inherit winetricks yad;
