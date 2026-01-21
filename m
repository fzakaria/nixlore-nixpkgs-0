From: "Hugh Mandalidis" <mandalidis.hugh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-airflow: remove pcre from build script
Date: Wed, 21 Jan 2026 10:50:19 +0000
Message-ID: <482239.patch.c89c21a32337@nixpkgs.nixlore.dev>
In-Reply-To: <482239@nixpkgs.nixlore.dev>
References: <482239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482239/commits/c89c21a323373c0662fc3d265d423d8d3798525c
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/python-package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 154886e64e0f..bce488ed44ec 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -310,13 +310,13 @@ buildPythonPackage rec {
   # Updates yarn.lock and package.json
   passthru.updateScript = writeScript "update.sh" ''
     #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p common-updater-scripts curl pcre "python3.withPackages (ps: with ps; [ pyyaml ])" yarn2nix
+    #!nix-shell -i bash -p common-updater-scripts curl "python3.withPackages (ps: with ps; [ pyyaml ])" yarn2nix
 
     set -euo pipefail
 
     # Get new version
     new_version="$(curl -s https://airflow.apache.org/docs/apache-airflow/stable/release_notes.html |
-      pcregrep -o1 'Airflow ([0-9.]+).' | head -1)"
+      grep -oE 'Airflow [0-9.]+' | head -1 | grep -oE '[0-9.]+')"
     update-source-version ${pname} "$new_version"
 
     # Update frontend
