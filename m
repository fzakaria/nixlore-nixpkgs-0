From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/44] i3altlayout: migrate to by-name
Date: Wed, 18 Feb 2026 16:32:51 +0000
Message-ID: <491803.patch.4cbbcc90c456@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/4cbbcc90c4567c0b3075715212d35b85d047c31d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/altlayout.nix          | 36 -------------------
 pkgs/by-name/i3/i3altlayout/package.nix       | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/altlayout.nix
 create mode 100644 pkgs/by-name/i3/i3altlayout/package.nix

diff --git a/pkgs/applications/window-managers/i3/altlayout.nix b/pkgs/applications/window-managers/i3/altlayout.nix
deleted file mode 100644
index 4e324c8cb7ef..000000000000
--- a/pkgs/applications/window-managers/i3/altlayout.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "i3altlayout";
-  version = "0.3";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1h0phf3s6ljffxw0bs73k041wildaz01h37iv5mxhami41wrh4qf";
-  };
-
-  pythonRemoveDeps = [ "enum-compat" ];
-
-  pythonPath = with python3Packages; [
-    i3ipc
-    docopt
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "i3altlayout" ];
-
-  meta = {
-    maintainers = with lib.maintainers; [ magnetophon ];
-    description = "Helps you handle more efficiently your screen real estate in i3wm by auto-splitting windows on their longest side";
-    mainProgram = "i3altlayout";
-    homepage = "https://github.com/deadc0de6/i3altlayout";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3altlayout/package.nix b/pkgs/by-name/i3/i3altlayout/package.nix
new file mode 100644
index 000000000000..4e324c8cb7ef
--- /dev/null
+++ b/pkgs/by-name/i3/i3altlayout/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "i3altlayout";
+  version = "0.3";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1h0phf3s6ljffxw0bs73k041wildaz01h37iv5mxhami41wrh4qf";
+  };
+
+  pythonRemoveDeps = [ "enum-compat" ];
+
+  pythonPath = with python3Packages; [
+    i3ipc
+    docopt
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "i3altlayout" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ magnetophon ];
+    description = "Helps you handle more efficiently your screen real estate in i3wm by auto-splitting windows on their longest side";
+    mainProgram = "i3altlayout";
+    homepage = "https://github.com/deadc0de6/i3altlayout";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f41ea6c65ba7..60589db564c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9509,8 +9509,6 @@ with pkgs;
 
   i3-rounded = callPackage ../applications/window-managers/i3/rounded.nix { };
 
-  i3altlayout = callPackage ../applications/window-managers/i3/altlayout.nix { };
-
   i3-balance-workspace =
     python3Packages.callPackage ../applications/window-managers/i3/balance-workspace.nix
       { };
