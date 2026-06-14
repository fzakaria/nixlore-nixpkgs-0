From: "Hawken Rives" <hawkrives@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sqlit-tui: use pymysql instead of mysql-connector
Date: Sun, 14 Jun 2026 02:58:59 +0000
Message-ID: <531545.patch.aa6e52c99dc8@nixpkgs.nixlore.dev>
In-Reply-To: <531545@nixpkgs.nixlore.dev>
References: <531545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531545/commits/aa6e52c99dc80b841208c559d3e46837d81d986d
X-GitHub-Login: hawkrives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlit v1.4.0's MySQL adapter uses PyMySQL (pymysql.connect(...)), not
mysql-connector. The only mysql.connector reference is an
importlib.util.find_spec legacy-detection hint. Because nixpkgs builds
mysql-connector as a C extension linked against mysql84, it dragged the
full mysql-8.4.x server into the closure, while the actually-required
pymysql was missing -- leaving the MySQL provider non-functional
(MissingDriverError).

Assisted-by: Claude Code (claude-opus-4-8)
---
 pkgs/by-name/sq/sqlit-tui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
index 02b192d386f6..2148ddab0d80 100644
--- a/pkgs/by-name/sq/sqlit-tui/package.nix
+++ b/pkgs/by-name/sq/sqlit-tui/package.nix
@@ -28,10 +28,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     duckdb
     keyring
     mariadb
-    mysql-connector
     oracledb
     paramiko
     psycopg2
+    pymysql
     pyodbc
     pyperclip
     sqlparse
