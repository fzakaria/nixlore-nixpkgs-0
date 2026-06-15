From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/38] pass2csv: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:13 +0000
Message-ID: <532002.patch.2e463ba0c1d3@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/2e463ba0c1d330e960b80cb3730aa6afbdf1f3f6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 429b3932ad9aac93210f6c7b0236f88ea43a7ddd)
---
 pkgs/by-name/pa/pass2csv/package.nix     | 35 ++++++++++++++++++++++++
 pkgs/tools/security/pass2csv/default.nix | 35 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/pa/pass2csv/package.nix
 delete mode 100644 pkgs/tools/security/pass2csv/default.nix

diff --git a/pkgs/by-name/pa/pass2csv/package.nix b/pkgs/by-name/pa/pass2csv/package.nix
new file mode 100644
index 000000000000..1bcc2707c964
--- /dev/null
+++ b/pkgs/by-name/pa/pass2csv/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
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
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    python-gnupg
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
index 1bcc2707c964..000000000000
--- a/pkgs/tools/security/pass2csv/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pass2csv";
-  version = "1.2.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-IdcSwQ9O2HmCvT8p4tC7e2GQuhkE3kvMINszZH970og=";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    setuptools
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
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
index 6a8c366cfcaa..898b7e9e97ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9217,8 +9217,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  pass2csv = callPackage ../tools/security/pass2csv { };
-
   pinboard = with python3Packages; toPythonApplication pinboard;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
