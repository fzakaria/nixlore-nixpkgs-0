From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rare: move to by-name, modernize
Date: Sat, 11 Oct 2025 22:48:00 +0000
Message-ID: <451165.patch.fda062121034@nixpkgs.nixlore.dev>
In-Reply-To: <451165@nixpkgs.nixlore.dev>
References: <451165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451165/commits/fda0621210345c67419f6978112da118cd9619cf
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rare/package.nix | 64 +++++++++++++++++++++++++++++++
 pkgs/games/rare/default.nix      | 66 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 -
 3 files changed, 64 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/ra/rare/package.nix
 delete mode 100644 pkgs/games/rare/default.nix

diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
new file mode 100644
index 000000000000..17946ca8e507
--- /dev/null
+++ b/pkgs/by-name/ra/rare/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  qt5,
+  legendary-gl,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rare";
+  version = "1.10.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RareDevs";
+    repo = "Rare";
+    tag = version;
+    hash = "sha256-2DtI5iaK4bYdGfIEhPy52WaEqh+IJMZ6qo/348lMnLY=";
+  };
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = [
+    legendary-gl
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    orjson
+    pypresence
+    pyqt5
+    qtawesome
+    requests
+    typing-extensions
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    install -Dm644 misc/rare.desktop -t $out/share/applications/
+    install -Dm644 $out/${python3Packages.python.sitePackages}/rare/resources/images/Rare.png $out/share/pixmaps/rare.png
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  # Project has no tests
+  doCheck = false;
+
+  meta = {
+    description = "GUI for Legendary, an Epic Games Launcher open source alternative";
+    homepage = "https://github.com/RareDevs/Rare";
+    maintainers = [ ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "rare";
+  };
+}
diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
deleted file mode 100644
index d3d74c09a34b..000000000000
--- a/pkgs/games/rare/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonApplication,
-  qt5,
-  legendary-gl,
-  orjson,
-  pypresence,
-  pyqt5,
-  python,
-  qtawesome,
-  requests,
-  setuptools,
-  typing-extensions,
-}:
-
-buildPythonApplication rec {
-  pname = "rare";
-  version = "1.10.11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "RareDevs";
-    repo = "Rare";
-    tag = version;
-    hash = "sha256-2DtI5iaK4bYdGfIEhPy52WaEqh+IJMZ6qo/348lMnLY=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-    qt5.wrapQtAppsHook
-  ];
-
-  propagatedBuildInputs = [
-    legendary-gl
-    orjson
-    pypresence
-    pyqt5
-    qtawesome
-    requests
-    typing-extensions
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    install -Dm644 misc/rare.desktop -t $out/share/applications/
-    install -Dm644 $out/${python.sitePackages}/rare/resources/images/Rare.png $out/share/pixmaps/rare.png
-  '';
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  # Project has no tests
-  doCheck = false;
-
-  meta = with lib; {
-    description = "GUI for Legendary, an Epic Games Launcher open source alternative";
-    homepage = "https://github.com/RareDevs/Rare";
-    maintainers = [ ];
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    mainProgram = "rare";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..62998c298d1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2225,8 +2225,6 @@ with pkgs;
 
   psrecord = python3Packages.callPackage ../tools/misc/psrecord { };
 
-  rare = python3Packages.callPackage ../games/rare { };
-
   renpy = callPackage ../by-name/re/renpy/package.nix { python3 = python312; };
 
   rmview = libsForQt5.callPackage ../applications/misc/remarkable/rmview { };
