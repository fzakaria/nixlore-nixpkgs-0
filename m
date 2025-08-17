From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] apache-airflow: move update script to separate file
Date: Sun, 17 Aug 2025 11:42:12 +0000
Message-ID: <434461.patch.e53f050baa46@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/e53f050baa46e79b9ec58ac4c2e4d22d835c564f
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ap/apache-airflow/python-package.nix      | 23 +------------------
 pkgs/by-name/ap/apache-airflow/update.sh      | 18 +++++++++++++++
 2 files changed, 19 insertions(+), 22 deletions(-)
 create mode 100755 pkgs/by-name/ap/apache-airflow/update.sh

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 58978b74e492..e3056ce7c4d0 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  writeScript,
   writableTmpDirAsHomeHook,
 
   # javascript
@@ -298,27 +297,7 @@ buildPythonPackage rec {
     "bash_operator_kill" # psutil.AccessDenied
   ];
 
-  # Updates yarn.lock and package.json
-  passthru.updateScript = writeScript "update.sh" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p common-updater-scripts curl "python3.withPackages (ps: with ps; [ pyyaml ])" yarn2nix
-
-    set -euo pipefail
-
-    # Get new version
-    new_version="$(curl -s https://airflow.apache.org/docs/apache-airflow/stable/release_notes.html |
-      grep -oE 'Airflow [0-9.]+' | head -1 | grep -oE '[0-9.]+')"
-    update-source-version ${pname} "$new_version"
-
-    # Update frontend
-    cd ./pkgs/servers/apache-airflow
-    curl -O https://raw.githubusercontent.com/apache/airflow/$new_version/airflow/www/yarn.lock
-    curl -O https://raw.githubusercontent.com/apache/airflow/$new_version/airflow/www/package.json
-    yarn2nix > yarn.nix
-
-    # update provider dependencies
-    ./update-providers.py
-  '';
+  passthru.updateScript = ./update.sh;
 
   # Note on testing the web UI:
   # You can (manually) test the web UI as follows:
diff --git a/pkgs/by-name/ap/apache-airflow/update.sh b/pkgs/by-name/ap/apache-airflow/update.sh
new file mode 100755
index 000000000000..319e9c70f3d6
--- /dev/null
+++ b/pkgs/by-name/ap/apache-airflow/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl pcre "python3.withPackages (ps: with ps; [ pyyaml ])" yarn2nix
+
+set -euo pipefail
+
+# Get new version
+new_version="$(curl -s https://airflow.apache.org/docs/apache-airflow/stable/release_notes.html |
+  pcregrep -o1 'Airflow ([0-9.]+).' | head -1)"
+update-source-version apache-airflow "$new_version"
+
+# Update frontend
+cd ./pkgs/servers/apache-airflow
+curl -O https://raw.githubusercontent.com/apache/airflow/$new_version/airflow/www/yarn.lock
+curl -O https://raw.githubusercontent.com/apache/airflow/$new_version/airflow/www/package.json
+yarn2nix > yarn.nix
+
+# update provider dependencies
+./update-providers.py
