From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zabbix-cli: add versionCheckHook, meta.changelog
Date: Mon, 06 Jul 2026 10:43:38 +0000
Message-ID: <538939.patch.64c843263c1b@nixpkgs.nixlore.dev>
In-Reply-To: <538939@nixpkgs.nixlore.dev>
References: <538939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538939/commits/64c843263c1b9bb338b7b7a1b9808ea9ed9a183d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zabbix-cli/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index fad89ac20c97..a7ce30a76548 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -3,8 +3,8 @@
   stdenv,
   fetchFromGitHub,
   python3Packages,
-  testers,
-  zabbix-cli,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -67,14 +67,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "zabbix_cli" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = zabbix-cli;
-    command = "HOME=$(mktemp -d) zabbix-cli --version";
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
 
   meta = {
     description = "Command-line interface for Zabbix";
     homepage = "https://github.com/unioslo/zabbix-cli";
+    changelog = "https://github.com/unioslo/zabbix-cli/blob/${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.gpl3Plus;
     mainProgram = "zabbix-cli";
     maintainers = [ lib.maintainers.anthonyroussel ];
