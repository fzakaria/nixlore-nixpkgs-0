From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/38] yokadi: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:41 +0000
Message-ID: <532002.patch.9de94f0812ee@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/9de94f0812ee54f1dab7518af2fa1cf428ef01f4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c4fd9af61f9a2b00162dffb7227098af1a97a30)
---
 pkgs/applications/misc/yokadi/default.nix | 35 -----------------------
 pkgs/by-name/yo/yokadi/package.nix        | 35 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/misc/yokadi/default.nix
 create mode 100644 pkgs/by-name/yo/yokadi/package.nix

diff --git a/pkgs/applications/misc/yokadi/default.nix b/pkgs/applications/misc/yokadi/default.nix
deleted file mode 100644
index 506143bce85d..000000000000
--- a/pkgs/applications/misc/yokadi/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchurl,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "yokadi";
-  version = "1.3.0";
-  format = "setuptools";
-
-  src = fetchurl {
-    url = "https://yokadi.github.io/download/${pname}-${version}.tar.gz";
-    hash = "sha256-zF2ffHeU+i7wzu1u4DhQ5zJXr8AjXboiyFAisXNX6TM=";
-  };
-
-  dependencies = with python3Packages; [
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
index 000000000000..506143bce85d
--- /dev/null
+++ b/pkgs/by-name/yo/yokadi/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchurl,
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
+  dependencies = with python3Packages; [
+    python-dateutil
+    sqlalchemy
+    setproctitle
+    icalendar
+    colorama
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
index ee671813175f..126066602e53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10344,8 +10344,6 @@ with pkgs;
 
   ydiff = with python3.pkgs; toPythonApplication ydiff;
 
-  yokadi = callPackage ../applications/misc/yokadi { };
-
   your-editor = callPackage ../applications/editors/your-editor { stdenv = gccStdenv; };
 
   youtube-dl = with python3Packages; toPythonApplication youtube-dl;
