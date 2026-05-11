From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/43] pass2csv: migrate to by-name
Date: Mon, 11 May 2026 22:15:59 +0000
Message-ID: <519173.patch.c88163ba300a@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/c88163ba300ae4b1cd13a98122ba5bfafe985954
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pass2csv/package.nix     | 35 ++++++++++++++++++++++
 pkgs/tools/security/pass2csv/default.nix | 37 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 35 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pa/pass2csv/package.nix
 delete mode 100644 pkgs/tools/security/pass2csv/default.nix

diff --git a/pkgs/by-name/pa/pass2csv/package.nix b/pkgs/by-name/pa/pass2csv/package.nix
new file mode 100644
index 000000000000..cd357c7755fe
--- /dev/null
+++ b/pkgs/by-name/pa/pass2csv/package.nix
@@ -0,0 +1,35 @@
+{
+  python3Packages,
+  fetchPypi,
+  lib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pass2csv";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IdcSwQ9O2HmCvT8p4tC7e2GQuhkE3kvMINszZH970og=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.setuptools
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.python-gnupg
+  ];
+
+  # Project has no tests.
+  doCheck = false;
+
+  meta = {
+    description = "Export pass(1), \"Standard unix password manager\", to CSV";
+    mainProgram = "pass2csv";
+    homepage = "https://codeberg.org/svartstare/pass2csv";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/security/pass2csv/default.nix b/pkgs/tools/security/pass2csv/default.nix
deleted file mode 100644
index 8325ebe8fef8..000000000000
--- a/pkgs/tools/security/pass2csv/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  buildPythonApplication,
-  fetchPypi,
-  lib,
-  python-gnupg,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "pass2csv";
-  version = "1.2.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-IdcSwQ9O2HmCvT8p4tC7e2GQuhkE3kvMINszZH970og=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
-    python-gnupg
-  ];
-
-  # Project has no tests.
-  doCheck = false;
-
-  meta = {
-    description = "Export pass(1), \"Standard unix password manager\", to CSV";
-    mainProgram = "pass2csv";
-    homepage = "https://codeberg.org/svartstare/pass2csv";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4301f72e3ca0..66dcaf582b89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9363,8 +9363,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  pass2csv = python3Packages.callPackage ../tools/security/pass2csv { };
-
   pinboard = with python3Packages; toPythonApplication pinboard;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
