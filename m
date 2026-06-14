From: "Hawken Rives" <hawkrives@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sqlit-tui: drop unused pyodbc dependency
Date: Sun, 14 Jun 2026 02:59:00 +0000
Message-ID: <531545.patch.bdb2e1aa0150@nixpkgs.nixlore.dev>
In-Reply-To: <531545@nixpkgs.nixlore.dev>
References: <531545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531545/commits/bdb2e1aa01509a1109b9889fd583da29bded209c
X-GitHub-Login: hawkrives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyodbc is not referenced anywhere in sqlit v1.4.0 source. The SQL Server
adapter uses mssql-python (not packaged in nixpkgs), so the mssql
provider is non-functional regardless and pyodbc contributes nothing.

Assisted-by: Claude Code (claude-opus-4-8)
---
 pkgs/by-name/sq/sqlit-tui/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
index 2148ddab0d80..f17c3177db11 100644
--- a/pkgs/by-name/sq/sqlit-tui/package.nix
+++ b/pkgs/by-name/sq/sqlit-tui/package.nix
@@ -32,7 +32,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     paramiko
     psycopg2
     pymysql
-    pyodbc
     pyperclip
     sqlparse
     sshtunnel
