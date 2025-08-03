From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmensamenu: migrate to by-name
Date: Sun, 03 Aug 2025 13:01:36 +0000
Message-ID: <430631.patch.374fe458ca3e@nixpkgs.nixlore.dev>
In-Reply-To: <430631@nixpkgs.nixlore.dev>
References: <430631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430631/commits/374fe458ca3e5d0b980ca4cc8779c23bebc07092
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dmensamenu: refactor package definitions and meta

dmensamenu: switch to dependencies
---
 pkgs/applications/misc/dmensamenu/default.nix | 42 -------------------
 .../misc/dmensamenu/dmenu-path.patch          | 13 ------
 pkgs/by-name/dm/dmensamenu/dmenu-path.patch   | 13 ++++++
 pkgs/by-name/dm/dmensamenu/package.nix        | 41 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 54 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/misc/dmensamenu/default.nix
 delete mode 100644 pkgs/applications/misc/dmensamenu/dmenu-path.patch
 create mode 100644 pkgs/by-name/dm/dmensamenu/dmenu-path.patch
 create mode 100644 pkgs/by-name/dm/dmensamenu/package.nix

diff --git a/pkgs/applications/misc/dmensamenu/default.nix b/pkgs/applications/misc/dmensamenu/default.nix
deleted file mode 100644
index a7703ee844f0..000000000000
--- a/pkgs/applications/misc/dmensamenu/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  replaceVars,
-  requests,
-  dmenu,
-}:
-
-buildPythonApplication rec {
-  pname = "dmensamenu";
-  version = "1.2.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "dotlambda";
-    repo = "dmensamenu";
-    rev = version;
-    sha256 = "1ck1i1k40bli6m3n49ff6987hglby9fn4vfr28jpkm3h70s2km3n";
-  };
-
-  patches = [
-    (replaceVars ./dmenu-path.patch {
-      inherit dmenu;
-    })
-  ];
-
-  propagatedBuildInputs = [
-    requests
-  ];
-
-  # No tests implemented
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/dotlambda/dmensamenu";
-    description = "Print German canteen menus using dmenu and OpenMensa";
-    mainProgram = "dmensamenu";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/applications/misc/dmensamenu/dmenu-path.patch b/pkgs/applications/misc/dmensamenu/dmenu-path.patch
deleted file mode 100644
index 1508e5142d29..000000000000
--- a/pkgs/applications/misc/dmensamenu/dmenu-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/dmensamenu/dmensamenu.py b/dmensamenu/dmensamenu.py
-index 7df49f2..052ef1b 100644
---- a/dmensamenu/dmensamenu.py
-+++ b/dmensamenu/dmensamenu.py
-@@ -99,7 +99,7 @@ def main():
-     parser.add_argument('--city',
-                         help='When searching for a canteen, only show the ones from the city specified'
-                             +' (case-insensitive).')
--    parser.add_argument('--dmenu', metavar='CMD', default='dmenu -i -l "$lines" -p "$date"',
-+    parser.add_argument('--dmenu', metavar='CMD', default='@dmenu@/bin/dmenu -i -l "$lines" -p "$date"',
-                         help='Command to execute. '
-                              'Can be used to pass custom parameters to dmenu. '
-                              'The shell variable $lines will be set to the number of items on the menu '
diff --git a/pkgs/by-name/dm/dmensamenu/dmenu-path.patch b/pkgs/by-name/dm/dmensamenu/dmenu-path.patch
new file mode 100644
index 000000000000..1508e5142d29
--- /dev/null
+++ b/pkgs/by-name/dm/dmensamenu/dmenu-path.patch
@@ -0,0 +1,13 @@
+diff --git a/dmensamenu/dmensamenu.py b/dmensamenu/dmensamenu.py
+index 7df49f2..052ef1b 100644
+--- a/dmensamenu/dmensamenu.py
++++ b/dmensamenu/dmensamenu.py
+@@ -99,7 +99,7 @@ def main():
+     parser.add_argument('--city',
+                         help='When searching for a canteen, only show the ones from the city specified'
+                             +' (case-insensitive).')
+-    parser.add_argument('--dmenu', metavar='CMD', default='dmenu -i -l "$lines" -p "$date"',
++    parser.add_argument('--dmenu', metavar='CMD', default='@dmenu@/bin/dmenu -i -l "$lines" -p "$date"',
+                         help='Command to execute. '
+                              'Can be used to pass custom parameters to dmenu. '
+                              'The shell variable $lines will be set to the number of items on the menu '
diff --git a/pkgs/by-name/dm/dmensamenu/package.nix b/pkgs/by-name/dm/dmensamenu/package.nix
new file mode 100644
index 000000000000..435ab331f363
--- /dev/null
+++ b/pkgs/by-name/dm/dmensamenu/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  replaceVars,
+  dmenu,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "dmensamenu";
+  version = "1.2.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "dotlambda";
+    repo = "dmensamenu";
+    tag = version;
+    hash = "sha256-dtQpNDhw1HklEtltYl3yiz54UDLOJWJHNZEuQGaIYbI=";
+  };
+
+  patches = [
+    (replaceVars ./dmenu-path.patch {
+      inherit dmenu;
+    })
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+  ];
+
+  # No tests implemented
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/dotlambda/dmensamenu";
+    description = "Print German canteen menus using dmenu and OpenMensa";
+    mainProgram = "dmensamenu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb2b8144aadd..2210f5954c05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11882,10 +11882,6 @@ with pkgs;
 
   dmenu-rs-enable-plugins = dmenu-rs.override { enablePlugins = true; };
 
-  dmensamenu = callPackage ../applications/misc/dmensamenu {
-    inherit (python3Packages) buildPythonApplication requests;
-  };
-
   inherit (callPackage ../applications/virtualization/docker { })
     docker_25
     docker_28
