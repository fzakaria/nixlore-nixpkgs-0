From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/38] remarkable-mouse: migrate to by-name
Date: Mon, 15 Jun 2026 15:01:52 +0000
Message-ID: <531983.patch.6427ceea1fad@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/6427ceea1fadc52e6092f56b843cb9f2f169ade4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 6bac179f7a65..123be04ab04d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1810,8 +1810,6 @@ with pkgs;
 
   pixcat = with python3Packages; toPythonApplication pixcat;
 
-  remarkable-mouse = callPackage ../applications/misc/remarkable/remarkable-mouse { };
-
   ropgadget = with python3Packages; toPythonApplication ropgadget;
 
   scour = with python3Packages; toPythonApplication scour;
