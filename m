From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.ocsipersist-sqlite-config: init at 2.0.0
Date: Mon, 21 Jul 2025 04:22:52 +0000
Message-ID: <427052.patch.7e2d49463803@nixpkgs.nixlore.dev>
In-Reply-To: <427052@nixpkgs.nixlore.dev>
References: <427052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427052/commits/7e2d494638038f775a4ead8fbc9bf1286a834ddf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.ocsipersist-pgsql-config: init at 2.0.0
---
 .../ocsipersist/pgsql-config.nix              | 23 +++++++++++++++++++
 .../ocsipersist/sqlite-config.nix             | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  8 +++++++
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ocsipersist/pgsql-config.nix
 create mode 100644 pkgs/development/ocaml-modules/ocsipersist/sqlite-config.nix

diff --git a/pkgs/development/ocaml-modules/ocsipersist/pgsql-config.nix b/pkgs/development/ocaml-modules/ocsipersist/pgsql-config.nix
new file mode 100644
index 000000000000..a5b1214bd736
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocsipersist/pgsql-config.nix
@@ -0,0 +1,23 @@
+{
+  buildDunePackage,
+  findlib,
+  ocsipersist-pgsql,
+  ocsigen_server,
+  xml-light,
+}:
+
+buildDunePackage {
+  pname = "ocsipersist-pgsql-config";
+  inherit (ocsipersist-pgsql) version src;
+
+  propagatedBuildInputs = [
+    findlib
+    ocsipersist-pgsql
+    ocsigen_server
+    xml-light
+  ];
+
+  meta = ocsipersist-pgsql.meta // {
+    description = "Ocsigen Server configuration file extension for ocsipersist-pgsql";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/ocsipersist/sqlite-config.nix b/pkgs/development/ocaml-modules/ocsipersist/sqlite-config.nix
new file mode 100644
index 000000000000..4c70f6c05133
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocsipersist/sqlite-config.nix
@@ -0,0 +1,23 @@
+{
+  buildDunePackage,
+  findlib,
+  ocsipersist-sqlite,
+  ocsigen_server,
+  xml-light,
+}:
+
+buildDunePackage {
+  pname = "ocsipersist-sqlite-config";
+  inherit (ocsipersist-sqlite) version src;
+
+  propagatedBuildInputs = [
+    findlib
+    ocsipersist-sqlite
+    ocsigen_server
+    xml-light
+  ];
+
+  meta = ocsipersist-sqlite.meta // {
+    description = "Ocsigen Server configuration file extension for ocsipersist-sqlite";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 523eaaf91e5a..78f6ccb93eb2 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1514,8 +1514,16 @@ let
 
         ocsipersist-pgsql = callPackage ../development/ocaml-modules/ocsipersist/pgsql.nix { };
 
+        ocsipersist-pgsql-config =
+          callPackage ../development/ocaml-modules/ocsipersist/pgsql-config.nix
+            { };
+
         ocsipersist-sqlite = callPackage ../development/ocaml-modules/ocsipersist/sqlite.nix { };
 
+        ocsipersist-sqlite-config =
+          callPackage ../development/ocaml-modules/ocsipersist/sqlite-config.nix
+            { };
+
         octavius = callPackage ../development/ocaml-modules/octavius { };
 
         ocurl = callPackage ../development/ocaml-modules/ocurl { };
