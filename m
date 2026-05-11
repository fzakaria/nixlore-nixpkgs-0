From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/43] gdbgui: migrate to by-name
Date: Mon, 11 May 2026 22:15:54 +0000
Message-ID: <519173.patch.a3e0c1cdf388@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/a3e0c1cdf388f50266e35d762bd5c5ca38751f0a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbgui/package.nix            | 53 +++++++++++++++++
 .../development/tools/misc/gdbgui/default.nix | 58 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 53 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/gd/gdbgui/package.nix
 delete mode 100644 pkgs/development/tools/misc/gdbgui/default.nix

diff --git a/pkgs/by-name/gd/gdbgui/package.nix b/pkgs/by-name/gd/gdbgui/package.nix
new file mode 100644
index 000000000000..21943f5672eb
--- /dev/null
+++ b/pkgs/by-name/gd/gdbgui/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  gdb,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gdbgui";
+
+  version = "0.15.3.0";
+  format = "setuptools";
+
+  buildInputs = [ gdb ];
+  propagatedBuildInputs = [
+    python3Packages.eventlet
+    python3Packages.flask-compress
+    python3Packages.flask-socketio
+    python3Packages.pygdbmi
+    python3Packages.pygments
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
+  };
+
+  postPatch = ''
+    echo ${version} > gdbgui/VERSION.txt
+    # relax version requirements
+    sed -i 's/==.*$//' requirements.txt
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/gdbgui \
+      --prefix PATH : ${lib.makeBinPath [ gdb ]}
+  '';
+
+  # tests do not work without stdout/stdin
+  doCheck = false;
+
+  meta = {
+    description = "Browser-based frontend for GDB";
+    mainProgram = "gdbgui";
+    homepage = "https://www.gdbgui.com/";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      yrashk
+      dump_stack
+    ];
+  };
+}
diff --git a/pkgs/development/tools/misc/gdbgui/default.nix b/pkgs/development/tools/misc/gdbgui/default.nix
deleted file mode 100644
index 0998ecaa38ba..000000000000
--- a/pkgs/development/tools/misc/gdbgui/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  gdb,
-  eventlet,
-  flask-compress,
-  flask-socketio,
-  pygdbmi,
-  pygments,
-}:
-
-buildPythonApplication rec {
-  pname = "gdbgui";
-
-  version = "0.15.3.0";
-  format = "setuptools";
-
-  buildInputs = [ gdb ];
-  propagatedBuildInputs = [
-    eventlet
-    flask-compress
-    flask-socketio
-    pygdbmi
-    pygments
-  ];
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
-  };
-
-  postPatch = ''
-    echo ${version} > gdbgui/VERSION.txt
-    # relax version requirements
-    sed -i 's/==.*$//' requirements.txt
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/gdbgui \
-      --prefix PATH : ${lib.makeBinPath [ gdb ]}
-  '';
-
-  # tests do not work without stdout/stdin
-  doCheck = false;
-
-  meta = {
-    description = "Browser-based frontend for GDB";
-    mainProgram = "gdbgui";
-    homepage = "https://www.gdbgui.com/";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      yrashk
-      dump_stack
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 175fd198f657..7d39b44e4663 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5527,8 +5527,6 @@ with pkgs;
 
   gede = libsForQt5.callPackage ../development/tools/misc/gede { };
 
-  gdbgui = python3Packages.callPackage ../development/tools/misc/gdbgui { };
-
   flex_2_5_35 = callPackage ../development/tools/parsing/flex/2.5.35.nix { };
   flex = callPackage ../development/tools/parsing/flex { };
 
