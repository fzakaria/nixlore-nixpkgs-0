From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] maestral-gui: move to by-name
Date: Sat, 31 Jan 2026 21:26:39 +0000
Message-ID: <485734.patch.78203ff35b3e@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/78203ff35b3e932b431b42e07ff9951572c1ddcd
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/maestral-qt/default.nix        | 76 -------------------
 pkgs/by-name/ma/maestral-gui/package.nix      | 73 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 73 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/applications/networking/maestral-qt/default.nix
 create mode 100644 pkgs/by-name/ma/maestral-gui/package.nix

diff --git a/pkgs/applications/networking/maestral-qt/default.nix b/pkgs/applications/networking/maestral-qt/default.nix
deleted file mode 100644
index b351009d549c..000000000000
--- a/pkgs/applications/networking/maestral-qt/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  qtbase,
-  qtsvg,
-  qtwayland,
-  nixosTests,
-  wrapQtAppsHook,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "maestral-qt";
-  version = "1.9.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "SamSchott";
-    repo = "maestral-qt";
-    tag = "v${version}";
-    hash = "sha256-FCn9ELbodk+zCJNmlOVoxE/KSSqbxy5HTB1vpiu7AJA=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python3.pkgs; [
-    click
-    markdown2
-    maestral
-    packaging
-    pyqt6
-  ];
-
-  buildInputs = [
-    qtwayland
-    qtbase
-    qtsvg # Needed for the systray icon
-  ];
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  dontWrapQtApps = true;
-
-  makeWrapperArgs = with python3.pkgs; [
-    # Firstly, add all necessary QT variables
-    "\${qtWrapperArgs[@]}"
-
-    # Add the installed directories to the python path so the daemon can find them
-    "--prefix PYTHONPATH : ${makePythonPath (requiredPythonModules maestral.propagatedBuildInputs)}"
-    "--prefix PYTHONPATH : ${makePythonPath [ maestral ]}"
-  ];
-
-  postInstall = ''
-    install -Dm444 -t $out/share/icons/hicolor/512x512/apps src/maestral_qt/resources/maestral.png
-  '';
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "maestral_qt" ];
-
-  passthru.tests.maestral = nixosTests.maestral;
-
-  meta = {
-    description = "GUI front-end for maestral (an open-source Dropbox client) for Linux";
-    homepage = "https://maestral.app";
-    changelog = "https://github.com/samschott/maestral/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      peterhoeg
-      sfrijters
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "maestral_qt";
-  };
-}
diff --git a/pkgs/by-name/ma/maestral-gui/package.nix b/pkgs/by-name/ma/maestral-gui/package.nix
new file mode 100644
index 000000000000..ba047ae40420
--- /dev/null
+++ b/pkgs/by-name/ma/maestral-gui/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  qt6,
+  nixosTests,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "maestral-qt";
+  version = "1.9.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SamSchott";
+    repo = "maestral-qt";
+    tag = "v${version}";
+    hash = "sha256-FCn9ELbodk+zCJNmlOVoxE/KSSqbxy5HTB1vpiu7AJA=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    click
+    markdown2
+    maestral
+    packaging
+    pyqt6
+  ];
+
+  buildInputs = [
+    qt6.qtwayland
+    qt6.qtbase
+    qt6.qtsvg # Needed for the systray icon
+  ];
+
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+
+  dontWrapQtApps = true;
+
+  makeWrapperArgs = with python3.pkgs; [
+    # Firstly, add all necessary QT variables
+    "\${qtWrapperArgs[@]}"
+
+    # Add the installed directories to the python path so the daemon can find them
+    "--prefix PYTHONPATH : ${makePythonPath (requiredPythonModules maestral.propagatedBuildInputs)}"
+    "--prefix PYTHONPATH : ${makePythonPath [ maestral ]}"
+  ];
+
+  postInstall = ''
+    install -Dm444 -t $out/share/icons/hicolor/512x512/apps src/maestral_qt/resources/maestral.png
+  '';
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "maestral_qt" ];
+
+  passthru.tests.maestral = nixosTests.maestral;
+
+  meta = {
+    description = "GUI front-end for maestral (an open-source Dropbox client) for Linux";
+    homepage = "https://maestral.app";
+    changelog = "https://github.com/samschott/maestral/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      sfrijters
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "maestral_qt";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e401cc20301e..905722874ae5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10942,8 +10942,6 @@ with pkgs;
 
   maestral = with python3Packages; toPythonApplication maestral;
 
-  maestral-gui = qt6Packages.callPackage ../applications/networking/maestral-qt { };
-
   myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
 
   lightdm_qt = lightdm.override { withQt5 = true; };
