From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/44] i3-resurrect: migrate to by-name
Date: Wed, 18 Feb 2026 16:32:59 +0000
Message-ID: <491803.patch.740bbde05d5a@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/740bbde05d5a4aef9af6e90ab39fa5456bdeec85
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/i3-resurrect.nix       | 43 -------------------
 pkgs/by-name/i3/i3-resurrect/package.nix      | 38 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/i3-resurrect.nix
 create mode 100644 pkgs/by-name/i3/i3-resurrect/package.nix

diff --git a/pkgs/applications/window-managers/i3/i3-resurrect.nix b/pkgs/applications/window-managers/i3/i3-resurrect.nix
deleted file mode 100644
index 1cfb8a616574..000000000000
--- a/pkgs/applications/window-managers/i3/i3-resurrect.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  click,
-  i3ipc,
-  psutil,
-  natsort,
-  fetchPypi,
-  xprop,
-  xdotool,
-  importlib-metadata,
-}:
-
-buildPythonApplication rec {
-  pname = "i3-resurrect";
-  version = "1.4.5";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-13FKRvEE4vHq5G51G1UyBnfNiWeS9Q/SYCG16E1Sn4c=";
-  };
-
-  propagatedBuildInputs = [
-    click
-    psutil
-    xprop
-    natsort
-    i3ipc
-    xdotool
-    importlib-metadata
-  ];
-  doCheck = false; # no tests
-
-  meta = {
-    homepage = "https://github.com/JonnyHaystack/i3-resurrect";
-    description = "Simple but flexible solution to saving and restoring i3 workspaces";
-    mainProgram = "i3-resurrect";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ magnetophon ];
-  };
-}
diff --git a/pkgs/by-name/i3/i3-resurrect/package.nix b/pkgs/by-name/i3/i3-resurrect/package.nix
new file mode 100644
index 000000000000..3966dce0fec5
--- /dev/null
+++ b/pkgs/by-name/i3/i3-resurrect/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  xprop,
+  xdotool,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "i3-resurrect";
+  version = "1.4.5";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-13FKRvEE4vHq5G51G1UyBnfNiWeS9Q/SYCG16E1Sn4c=";
+  };
+
+  propagatedBuildInputs = [
+    python3Packages.click
+    python3Packages.psutil
+    xprop
+    python3Packages.natsort
+    python3Packages.i3ipc
+    xdotool
+    python3Packages.importlib-metadata
+  ];
+  doCheck = false; # no tests
+
+  meta = {
+    homepage = "https://github.com/JonnyHaystack/i3-resurrect";
+    description = "Simple but flexible solution to saving and restoring i3 workspaces";
+    mainProgram = "i3-resurrect";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ magnetophon ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9fafdf995ed..eb808e63e450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9513,8 +9513,6 @@ with pkgs;
 
   i3-ratiosplit = callPackage ../applications/window-managers/i3/i3-ratiosplit.nix { };
 
-  i3-resurrect = python3Packages.callPackage ../applications/window-managers/i3/i3-resurrect.nix { };
-
   i3-swallow = python3Packages.callPackage ../applications/window-managers/i3/swallow.nix { };
 
   i3blocks = callPackage ../applications/window-managers/i3/blocks.nix { };
