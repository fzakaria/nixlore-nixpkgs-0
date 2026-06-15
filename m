From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/38] gdbgui: migrate to by-name
Date: Mon, 15 Jun 2026 15:02:04 +0000
Message-ID: <531983.patch.19c199ecf9f3@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/19c199ecf9f3bb1ac4948ef900be828ad389fb0a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbgui/package.nix            | 57 +++++++++++++++++++
 .../development/tools/misc/gdbgui/default.nix | 57 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/gd/gdbgui/package.nix
 delete mode 100644 pkgs/development/tools/misc/gdbgui/default.nix

diff --git a/pkgs/by-name/gd/gdbgui/package.nix b/pkgs/by-name/gd/gdbgui/package.nix
new file mode 100644
index 000000000000..ae7e1b01cbe6
--- /dev/null
+++ b/pkgs/by-name/gd/gdbgui/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  gdb,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gdbgui";
+  version = "0.15.3.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
+  };
+
+  postPatch = ''
+    echo ${finalAttrs.version} > gdbgui/VERSION.txt
+    # relax version requirements
+    sed -i 's/==.*$//' requirements.txt
+  '';
+
+  build-system = with python3Packages; [ setuptools ];
+
+  buildInputs = [ gdb ];
+
+  dependencies = with python3Packages; [
+    eventlet
+    flask-compress
+    flask-socketio
+    pygdbmi
+    pygments
+  ];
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
+})
diff --git a/pkgs/development/tools/misc/gdbgui/default.nix b/pkgs/development/tools/misc/gdbgui/default.nix
deleted file mode 100644
index ae7e1b01cbe6..000000000000
--- a/pkgs/development/tools/misc/gdbgui/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-  gdb,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "gdbgui";
-  version = "0.15.3.0";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
-  };
-
-  postPatch = ''
-    echo ${finalAttrs.version} > gdbgui/VERSION.txt
-    # relax version requirements
-    sed -i 's/==.*$//' requirements.txt
-  '';
-
-  build-system = with python3Packages; [ setuptools ];
-
-  buildInputs = [ gdb ];
-
-  dependencies = with python3Packages; [
-    eventlet
-    flask-compress
-    flask-socketio
-    pygdbmi
-    pygments
-  ];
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
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1a0f534ed5f..7d75fc4901cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5377,8 +5377,6 @@ with pkgs;
     haskellPackages.callPackage ../tools/misc/fffuu { }
   );
 
-  gdbgui = callPackage ../development/tools/misc/gdbgui { };
-
   flex_2_5_35 = callPackage ../development/tools/parsing/flex/2.5.35.nix { };
   flex = callPackage ../development/tools/parsing/flex { };
 
