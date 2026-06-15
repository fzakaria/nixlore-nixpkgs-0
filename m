From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/38] gdbgui: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:51 +0000
Message-ID: <532002.patch.2c3007401e15@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/2c3007401e1528fb3adb21dc78ce86846fdcbe1c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19c199ecf9f3bb1ac4948ef900be828ad389fb0a)
---
 pkgs/by-name/gd/gdbgui/package.nix            | 54 +++++++++++++++++++
 .../development/tools/misc/gdbgui/default.nix | 54 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/gd/gdbgui/package.nix
 delete mode 100644 pkgs/development/tools/misc/gdbgui/default.nix

diff --git a/pkgs/by-name/gd/gdbgui/package.nix b/pkgs/by-name/gd/gdbgui/package.nix
new file mode 100644
index 000000000000..a64c37640a15
--- /dev/null
+++ b/pkgs/by-name/gd/gdbgui/package.nix
@@ -0,0 +1,54 @@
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
+
+  propagatedBuildInputs = with python3Packages; [
+    eventlet
+    flask-compress
+    flask-socketio
+    pygdbmi
+    pygments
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
index a64c37640a15..000000000000
--- a/pkgs/development/tools/misc/gdbgui/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-  gdb,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "gdbgui";
-
-  version = "0.15.3.0";
-  format = "setuptools";
-
-  buildInputs = [ gdb ];
-
-  propagatedBuildInputs = with python3Packages; [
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
index 95984ad974be..dce50e901003 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5480,8 +5480,6 @@ with pkgs;
     haskellPackages.callPackage ../tools/misc/fffuu { }
   );
 
-  gdbgui = callPackage ../development/tools/misc/gdbgui { };
-
   flex_2_5_35 = callPackage ../development/tools/parsing/flex/2.5.35.nix { };
   flex = callPackage ../development/tools/parsing/flex { };
 
