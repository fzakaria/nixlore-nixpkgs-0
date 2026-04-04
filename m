From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvtool: migrate to by-name
Date: Sat, 04 Apr 2026 15:30:12 +0000
Message-ID: <506658.patch.b27dfb41d071@nixpkgs.nixlore.dev>
In-Reply-To: <506658@nixpkgs.nixlore.dev>
References: <506658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506658/commits/b27dfb41d0719d2b8e3f614f46a7913179a2ff3e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvtool/package.nix           | 24 +++++++++++++++++++
 .../development/ocaml-modules/csv/csvtool.nix | 24 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/cs/csvtool/package.nix
 delete mode 100644 pkgs/development/ocaml-modules/csv/csvtool.nix

diff --git a/pkgs/by-name/cs/csvtool/package.nix b/pkgs/by-name/cs/csvtool/package.nix
new file mode 100644
index 000000000000..9c7eb763f64a
--- /dev/null
+++ b/pkgs/by-name/cs/csvtool/package.nix
@@ -0,0 +1,24 @@
+{ ocamlPackages }:
+
+let
+  inherit (ocamlPackages) buildDunePackage csv uutf;
+in
+
+buildDunePackage {
+  pname = "csvtool";
+  inherit (csv) src version;
+
+  duneVersion = "3";
+
+  buildInputs = [
+    csv
+    uutf
+  ];
+
+  doCheck = true;
+
+  meta = csv.meta // {
+    description = "Command line tool for handling CSV files";
+    mainProgram = "csvtool";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/csv/csvtool.nix b/pkgs/development/ocaml-modules/csv/csvtool.nix
deleted file mode 100644
index 9c7eb763f64a..000000000000
--- a/pkgs/development/ocaml-modules/csv/csvtool.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ ocamlPackages }:
-
-let
-  inherit (ocamlPackages) buildDunePackage csv uutf;
-in
-
-buildDunePackage {
-  pname = "csvtool";
-  inherit (csv) src version;
-
-  duneVersion = "3";
-
-  buildInputs = [
-    csv
-    uutf
-  ];
-
-  doCheck = true;
-
-  meta = csv.meta // {
-    description = "Command line tool for handling CSV files";
-    mainProgram = "csvtool";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10e58b8c0268..f7ca12ffc175 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1694,8 +1694,6 @@ with pkgs;
 
   csv2md = with python3Packages; toPythonApplication csv2md;
 
-  csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
-
   dataclass-wizard = with python3Packages; toPythonApplication dataclass-wizard;
 
   datasette = with python3Packages; toPythonApplication datasette;
