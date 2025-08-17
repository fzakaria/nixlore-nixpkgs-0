From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] apache-airflow: move build dependenies to build-system
Date: Sun, 17 Aug 2025 11:42:10 +0000
Message-ID: <434461.patch.cf4435aea53d@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/cf4435aea53d7c52bb4327a337b4e7ea23c54dee
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ap/apache-airflow/python-package.nix      | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 2f5dab9fb159..cfc670fa04aa 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -208,7 +208,17 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
-  build-system = [ hatchling ];
+  build-system = [
+    gitdb
+    gitpython
+    hatchling
+    packaging
+    pathspec
+    pluggy
+    smmap
+    tomli
+    trove-classifiers
+  ];
 
   dependencies = [
     alembic
@@ -224,8 +234,6 @@ buildPythonPackage rec {
     flask-login
     flask-session
     fsspec
-    gitdb
-    gitpython
     gunicorn
     lazy-object-proxy
     linkify-it-py
@@ -234,25 +242,19 @@ buildPythonPackage rec {
     methodtools
     opentelemetry-api
     opentelemetry-exporter-otlp
-    packaging
     pandas
-    pathspec
     pendulum
-    pluggy
     psutil
     python-daemon
     python-nvd3
     python-slugify
     rich-argparse
     setproctitle
-    smmap
     sqlalchemy
     sqlalchemy-jsonfield
     tabulate
     tenacity
     termcolor
-    tomli
-    trove-classifiers
     universal-pathlib
   ]
   ++ providerPackages;
