From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix-cli: 3.5.2 -> 3.5.3
Date: Thu, 16 Oct 2025 10:13:41 +0000
Message-ID: <452538.patch.d4f7c29543fe@nixpkgs.nixlore.dev>
In-Reply-To: <452538@nixpkgs.nixlore.dev>
References: <452538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452538/commits/d4f7c29543fecd7ba37dd31f0b6552b5c7b9c322
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/unioslo/zabbix-cli/compare/3.5.2...3.5.3
---
 pkgs/by-name/za/zabbix-cli/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index a5faee7d7820..f21176fb6f8a 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zabbix-cli";
-  version = "3.5.2";
+  version = "3.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unioslo";
     repo = "zabbix-cli";
     tag = version;
-    hash = "sha256-Sgt3kVbyzNJCSVUYErHNOrgc7Jd3tIwYhwOESRPeAyw=";
+    hash = "sha256-Fk3o0+cNCX/ixqNd9oldY6JJ+wQWlMjBAEwuAWCLURQ=";
   };
 
   build-system = with python3Packages; [
@@ -56,6 +56,11 @@ python3Packages.buildPythonApplication rec {
     export HOME=$(mktemp -d)
   '';
 
+  disabledTests = [
+    # Disable failing test with Click >= v8.2.0
+    "test_patch_get_click_type"
+  ];
+
   pythonImportsCheck = [ "zabbix_cli" ];
 
   passthru.tests.version = testers.testVersion {
