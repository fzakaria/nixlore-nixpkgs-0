From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.maubot: migrate to pyproject
Date: Sun, 14 Jun 2026 00:11:58 +0000
Message-ID: <531500.patch.b70f790be90e@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/b70f790be90eb88990bc9548b1d955233be76e7f
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/maubot/default.nix         | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/maubot/default.nix b/pkgs/development/python-modules/maubot/default.nix
index 2b8f15339a51..31a085ef676f 100644
--- a/pkgs/development/python-modules/maubot/default.nix
+++ b/pkgs/development/python-modules/maubot/default.nix
@@ -23,13 +23,17 @@ let
       sqlalchemy = final.buildPythonPackage rec {
         pname = "SQLAlchemy";
         version = "1.3.24";
-        format = "setuptools";
+        pyproject = true;
 
         src = fetchPypi {
           inherit pname version;
           sha256 = "sha256-67t3fL+TEjWbiXv4G6ANrg9ctp+6KhgmXcwYpvXvdRk=";
         };
 
+        build-system = with final; [
+          setuptools
+        ];
+
         postInstall = ''
           sed -e 's:--max-worker-restart=5::g' -i setup.cfg
         '';
@@ -43,7 +47,7 @@ let
   maubot = python.pkgs.buildPythonPackage rec {
     pname = "maubot";
     version = "0.6.0";
-    format = "setuptools";
+    pyproject = true;
 
     src = fetchPypi {
       inherit pname version;
@@ -58,7 +62,11 @@ let
       })
     ];
 
-    propagatedBuildInputs =
+    build-system = with python.pkgs; [
+      setuptools
+    ];
+
+    dependencies =
       with python.pkgs;
       [
         # requirements.txt
@@ -76,7 +84,6 @@ let
         colorama
         questionary
         jinja2
-        setuptools
       ]
       # optional-requirements.txt
       ++ lib.optionals encryptionSupport [
@@ -98,6 +105,11 @@ let
       rm $out/example-config.yaml
     '';
 
+    pythonRelaxDeps = [
+      "bcrypt"
+      "ruamel.yaml"
+    ];
+
     pythonImportsCheck = [
       "maubot"
     ];
