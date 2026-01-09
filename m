From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix-cli: remove superfluous pythonOlder
Date: Fri, 09 Jan 2026 12:40:53 +0000
Message-ID: <478397.patch.524205891d81@nixpkgs.nixlore.dev>
In-Reply-To: <478397@nixpkgs.nixlore.dev>
References: <478397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478397/commits/524205891d81db41143a9f57d260dfe063500ad3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zabbix-cli/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index 507bf295a541..abcee7fc99e3 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -27,7 +27,6 @@ python3Packages.buildPythonApplication rec {
     with python3Packages;
     [
       httpx
-      httpx.optional-dependencies.socks
       packaging
       platformdirs
       prompt-toolkit
@@ -41,9 +40,7 @@ python3Packages.buildPythonApplication rec {
       typer
       typing-extensions
     ]
-    ++ lib.optionals (pythonOlder "3.10") [
-      importlib-metadata
-    ];
+    ++ httpx.optional-dependencies.socks;
 
   nativeCheckInputs = with python3Packages; [
     freezegun
