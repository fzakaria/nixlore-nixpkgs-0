From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/43] remarkable-mouse: migrate to by-name
Date: Mon, 11 May 2026 22:15:30 +0000
Message-ID: <519173.patch.387f4b71b635@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/387f4b71b635bd5587ded3366d6e0c9cf511d363
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remarkable/remarkable-mouse/default.nix   | 45 -------------------
 pkgs/by-name/re/remarkable-mouse/package.nix  | 39 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
 create mode 100644 pkgs/by-name/re/remarkable-mouse/package.nix

diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
deleted file mode 100644
index c77cb1ca44f5..000000000000
--- a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  libevdev,
-  paramiko,
-  pynput,
-  setuptools,
-  screeninfo,
-  tkinter,
-}:
-
-buildPythonApplication {
-  pname = "remarkable-mouse";
-  version = "unstable-2024-02-23";
-
-  src = fetchFromGitHub {
-    owner = "Evidlo";
-    repo = "remarkable_mouse";
-    rev = "05142ef37a8b3f9e350156a14c2dec6844ed0ea8";
-    hash = "sha256-0X/7SIfSnlEL98fxJBAYrHAkRmdtymqA7xBmVoa5VIw=";
-  };
-
-  pyproject = true;
-  build-system = [ setuptools ];
-
-  propagatedBuildInputs = [
-    screeninfo
-    paramiko
-    pynput
-    libevdev
-    tkinter
-  ];
-
-  # no tests
-  doCheck = false;
-  pythonImportsCheck = [ "remarkable_mouse" ];
-
-  meta = {
-    description = "Program to use a reMarkable as a graphics tablet";
-    homepage = "https://github.com/evidlo/remarkable_mouse";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.nickhu ];
-  };
-}
diff --git a/pkgs/by-name/re/remarkable-mouse/package.nix b/pkgs/by-name/re/remarkable-mouse/package.nix
new file mode 100644
index 000000000000..f88b046e17e0
--- /dev/null
+++ b/pkgs/by-name/re/remarkable-mouse/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "remarkable-mouse";
+  version = "unstable-2024-02-23";
+
+  src = fetchFromGitHub {
+    owner = "Evidlo";
+    repo = "remarkable_mouse";
+    rev = "05142ef37a8b3f9e350156a14c2dec6844ed0ea8";
+    hash = "sha256-0X/7SIfSnlEL98fxJBAYrHAkRmdtymqA7xBmVoa5VIw=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+
+  propagatedBuildInputs = [
+    python3Packages.screeninfo
+    python3Packages.paramiko
+    python3Packages.pynput
+    python3Packages.libevdev
+    python3Packages.tkinter
+  ];
+
+  # no tests
+  doCheck = false;
+  pythonImportsCheck = [ "remarkable_mouse" ];
+
+  meta = {
+    description = "Program to use a reMarkable as a graphics tablet";
+    homepage = "https://github.com/evidlo/remarkable_mouse";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.nickhu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1123dbae9d27..6354d997cef4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1870,8 +1870,6 @@ with pkgs;
 
   pixcat = with python3Packages; toPythonApplication pixcat;
 
-  remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
-
   ropgadget = with python3Packages; toPythonApplication ropgadget;
 
   scour = with python3Packages; toPythonApplication scour;
