From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/43] yokadi: migrate to by-name
Date: Mon, 11 May 2026 22:16:04 +0000
Message-ID: <519173.patch.3b4afb030538@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/3b4afb0305383b4a2013ca0dcc3afb766f144c41
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yokadi/default.nix | 40 -----------------------
 pkgs/by-name/yo/yokadi/package.nix        | 35 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 35 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/misc/yokadi/default.nix
 create mode 100644 pkgs/by-name/yo/yokadi/package.nix

diff --git a/pkgs/applications/misc/yokadi/default.nix b/pkgs/applications/misc/yokadi/default.nix
deleted file mode 100644
index 2922ac095448..000000000000
--- a/pkgs/applications/misc/yokadi/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchurl,
-  buildPythonApplication,
-  python-dateutil,
-  sqlalchemy,
-  setproctitle,
-  icalendar,
-  colorama,
-}:
-
-buildPythonApplication rec {
-  pname = "yokadi";
-  version = "1.3.0";
-  format = "setuptools";
-
-  src = fetchurl {
-    url = "https://yokadi.github.io/download/${pname}-${version}.tar.gz";
-    hash = "sha256-zF2ffHeU+i7wzu1u4DhQ5zJXr8AjXboiyFAisXNX6TM=";
-  };
-
-  dependencies = [
-    python-dateutil
-    sqlalchemy
-    setproctitle
-    icalendar
-    colorama
-  ];
-
-  # Yokadi doesn't have any tests
-  doCheck = false;
-
-  meta = {
-    description = "Command line oriented, sqlite powered, todo-list";
-    homepage = "https://yokadi.github.io/index.html";
-    mainProgram = "yokadi";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.nkpvk ];
-  };
-}
diff --git a/pkgs/by-name/yo/yokadi/package.nix b/pkgs/by-name/yo/yokadi/package.nix
new file mode 100644
index 000000000000..4e9c73b1ded5
--- /dev/null
+++ b/pkgs/by-name/yo/yokadi/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchurl,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "yokadi";
+  version = "1.3.0";
+  format = "setuptools";
+
+  src = fetchurl {
+    url = "https://yokadi.github.io/download/${pname}-${version}.tar.gz";
+    hash = "sha256-zF2ffHeU+i7wzu1u4DhQ5zJXr8AjXboiyFAisXNX6TM=";
+  };
+
+  dependencies = [
+    python3Packages.python-dateutil
+    python3Packages.sqlalchemy
+    python3Packages.setproctitle
+    python3Packages.icalendar
+    python3Packages.colorama
+  ];
+
+  # Yokadi doesn't have any tests
+  doCheck = false;
+
+  meta = {
+    description = "Command line oriented, sqlite powered, todo-list";
+    homepage = "https://yokadi.github.io/index.html";
+    mainProgram = "yokadi";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.nkpvk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1aefbe5cad1d..90fb07b1cdab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10517,8 +10517,6 @@ with pkgs;
 
   ydiff = with python3.pkgs; toPythonApplication ydiff;
 
-  yokadi = python3Packages.callPackage ../applications/misc/yokadi { };
-
   your-editor = callPackage ../applications/editors/your-editor { stdenv = gccStdenv; };
 
   youtube-dl = with python3Packages; toPythonApplication youtube-dl;
