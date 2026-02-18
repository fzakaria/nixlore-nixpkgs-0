From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/44] i3-balance-workspace: migrate to by-name
Date: Wed, 18 Feb 2026 16:32:57 +0000
Message-ID: <491803.patch.b1fb3913107c@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/b1fb3913107c72eecd97129ffb61a47ee4dc263d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/balance-workspace.nix  | 30 -------------------
 .../i3/i3-balance-workspace/package.nix       | 29 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 29 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/balance-workspace.nix
 create mode 100644 pkgs/by-name/i3/i3-balance-workspace/package.nix

diff --git a/pkgs/applications/window-managers/i3/balance-workspace.nix b/pkgs/applications/window-managers/i3/balance-workspace.nix
deleted file mode 100644
index d372bb21c9b1..000000000000
--- a/pkgs/applications/window-managers/i3/balance-workspace.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  i3ipc,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "i3-balance-workspace";
-  version = "1.8.6";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-zJdn/Q6r60FQgfehtQfeDkmN0Rz3ZaqgNhiWvjyQFy0=";
-  };
-
-  propagatedBuildInputs = [ i3ipc ];
-
-  doCheck = false; # project has no test
-  pythonImportsCheck = [ "i3_balance_workspace" ];
-
-  meta = {
-    description = "Balance windows and workspaces in i3wm";
-    homepage = "https://pypi.org/project/i3-balance-workspace/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
-    mainProgram = "i3_balance_workspace";
-  };
-})
diff --git a/pkgs/by-name/i3/i3-balance-workspace/package.nix b/pkgs/by-name/i3/i3-balance-workspace/package.nix
new file mode 100644
index 000000000000..5654bbf9749b
--- /dev/null
+++ b/pkgs/by-name/i3/i3-balance-workspace/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "i3-balance-workspace";
+  version = "1.8.6";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-zJdn/Q6r60FQgfehtQfeDkmN0Rz3ZaqgNhiWvjyQFy0=";
+  };
+
+  propagatedBuildInputs = [ python3Packages.i3ipc ];
+
+  doCheck = false; # project has no test
+  pythonImportsCheck = [ "i3_balance_workspace" ];
+
+  meta = {
+    description = "Balance windows and workspaces in i3wm";
+    homepage = "https://pypi.org/project/i3-balance-workspace/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euxane ];
+    mainProgram = "i3_balance_workspace";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60b8aa3ed771..c9fafdf995ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,10 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3-balance-workspace =
-    python3Packages.callPackage ../applications/window-managers/i3/balance-workspace.nix
-      { };
-
   i3-cycle-focus = callPackage ../applications/window-managers/i3/cycle-focus.nix { };
 
   i3-easyfocus = callPackage ../applications/window-managers/i3/easyfocus.nix { };
