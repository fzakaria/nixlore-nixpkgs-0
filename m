From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] zabbix-cli: 3.5.3 -> 3.6.2
Date: Sun, 14 Dec 2025 03:01:10 +0000
Message-ID: <470595.patch.451d1eba63dc@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/451d1eba63dc8cebc19aab9d79fe3f275279ed95
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/unioslo/zabbix-cli/compare/3.5.3...3.6.2
---
 pkgs/by-name/za/zabbix-cli/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index f21176fb6f8a..507bf295a541 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3Packages,
   testers,
@@ -8,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zabbix-cli";
-  version = "3.5.3";
+  version = "3.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unioslo";
     repo = "zabbix-cli";
     tag = version;
-    hash = "sha256-Fk3o0+cNCX/ixqNd9oldY6JJ+wQWlMjBAEwuAWCLURQ=";
+    hash = "sha256-Y4IR/le+7X3MYmrVnZMr+Gu59LkCB5UfMJ2s9ovSjLM=";
   };
 
   build-system = with python3Packages; [
@@ -33,6 +34,7 @@ python3Packages.buildPythonApplication rec {
       pydantic
       requests
       rich
+      shellingham
       strenum
       tomli
       tomli-w
@@ -59,6 +61,15 @@ python3Packages.buildPythonApplication rec {
   disabledTests = [
     # Disable failing test with Click >= v8.2.0
     "test_patch_get_click_type"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Requires network access
+    "test_authenticator_login_with_any"
+    "test_client_auth_method"
+    "test_client_logout"
+    # PermissionError: [Errno 1] Operation not permitted: 'ps'
+    "test_is_headless_map"
+    "test_is_headless_set_false"
   ];
 
   pythonImportsCheck = [ "zabbix_cli" ];
