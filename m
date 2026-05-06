From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/38] apache-airflow: fix build
Date: Wed, 06 May 2026 22:22:52 +0000
Message-ID: <517462.patch.d261064eef49@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/d261064eef49204d8633a13ea862caacbbb60586
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/python-package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index d08ed53b8079..ac522c31857b 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -200,6 +200,7 @@ let
       sed -i -E 's/"apache-airflow-task-sdk[^"]+",//' pyproject.toml
 
       substituteInPlace pyproject.toml \
+        --replace-fail "GitPython==3.1.45" "GitPython" \
         --replace-fail "hatchling==1.27.0" "hatchling" \
         --replace-fail "trove-classifiers==2025.9.11.17" "trove-classifiers"
 
@@ -286,6 +287,7 @@ let
       # Temporary to fix CI only:
       # https://github.com/apache/airflow/commit/c474be9ff06cf16bf96f93de9a09e30ffc476bee
       "fastapi"
+      "universal-pathlib"
     ];
   };
 
@@ -337,6 +339,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace-fail "GitPython==3.1.45" "GitPython" \
       --replace-fail "hatchling==1.27.0" "hatchling" \
       --replace-fail "trove-classifiers==2025.9.11.17" "trove-classifiers"
   '';
