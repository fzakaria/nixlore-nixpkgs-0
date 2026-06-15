From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/38] remarkable-mouse: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:39 +0000
Message-ID: <532002.patch.1e9346860e9b@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/1e9346860e9b8cabc38256e9084ddcafcfef69c3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6427ceea1fadc52e6092f56b843cb9f2f169ade4)
---
 .../remarkable/remarkable-mouse/default.nix   | 39 -------------------
 pkgs/by-name/re/remarkable-mouse/package.nix  | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
 create mode 100644 pkgs/by-name/re/remarkable-mouse/package.nix

diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
deleted file mode 100644
index f446cac8c610..000000000000
--- a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication {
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
-  build-system = with python3Packages; [ setuptools ];
-
-  propagatedBuildInputs = with python3Packages; [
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
index 000000000000..f446cac8c610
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
+  build-system = with python3Packages; [ setuptools ];
+
+  propagatedBuildInputs = with python3Packages; [
+    screeninfo
+    paramiko
+    pynput
+    libevdev
+    tkinter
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
index 1d589e120f6e..8c536452fb58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1830,8 +1830,6 @@ with pkgs;
 
   psrecord = python3Packages.callPackage ../tools/misc/psrecord { };
 
-  remarkable-mouse = callPackage ../applications/misc/remarkable/remarkable-mouse { };
-
   ropgadget = with python3Packages; toPythonApplication ropgadget;
 
   scour = with python3Packages; toPythonApplication scour;
