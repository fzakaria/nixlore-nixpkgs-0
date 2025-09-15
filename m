From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite3-to-mysql: 2.4.2 -> 2.4.5
Date: Mon, 15 Sep 2025 16:24:06 +0000
Message-ID: <443202.patch.709e9c4de274@nixpkgs.nixlore.dev>
In-Reply-To: <443202@nixpkgs.nixlore.dev>
References: <443202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443202/commits/709e9c4de274d9e5a359a5c093915f9ce8402974
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/sq/sqlite3-to-mysql/package.nix | 40 ++++++++++----------
 1 file changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
index 140b173e851f..79a7e7d111c9 100644
--- a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
+++ b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
@@ -10,37 +10,39 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sqlite3-to-mysql";
-  version = "2.4.2";
+  version = "2.4.5";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "techouse";
     repo = "sqlite3-to-mysql";
     tag = "v${version}";
-    hash = "sha256-wyUJW7G92O3jnwSL5zFy/k/jI6c1H23xYcq7S8wAmsc=";
+    hash = "sha256-oJQR54g6TAf1jZOa2RXJxmBVbC65nmb2KRQpgppK6us=";
   };
 
   build-system = with python3Packages; [
     hatchling
   ];
 
-  dependencies = with python3Packages; [
-    click
-    mysql-connector
-    pytimeparse2
-    pymysql
-    pymysqlsa
-    simplejson
-    sqlalchemy
-    sqlalchemy-utils
-    tqdm
-    tabulate
-    unidecode
-    packaging
-    mysql80
-    python-dateutil
-    types-python-dateutil
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      click
+      mysql-connector
+      pytimeparse2
+      pymysql
+      pymysqlsa
+      simplejson
+      sqlalchemy
+      sqlalchemy-utils
+      tqdm
+      tabulate
+      unidecode
+      packaging
+      mysql80
+      python-dateutil
+    ]
+    ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];
 
   pythonRelaxDeps = [
     "mysql-connector-python"
