From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zabbix-cli: 3.6.3 -> 3.7.0
Date: Mon, 06 Jul 2026 10:43:37 +0000
Message-ID: <538939.patch.ae680d51ed7c@nixpkgs.nixlore.dev>
In-Reply-To: <538939@nixpkgs.nixlore.dev>
References: <538939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538939/commits/ae680d51ed7cd484cb2696b06de357b8282dde0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zabbix-cli/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index 17f749e2ef3a..fad89ac20c97 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zabbix-cli";
-  version = "3.6.3";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unioslo";
     repo = "zabbix-cli";
     tag = finalAttrs.version;
-    hash = "sha256-FbLKU8pjnKpVLE85zkxOmvc6rbhc3x6JdKiI7SdSn1w=";
+    hash = "sha256-pI6UEI8Jx481rS/cTGBsQCtOGB+vMC1epYO8Pqkn4K0=";
   };
 
   build-system = with python3Packages; [
@@ -55,11 +55,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     export HOME=$(mktemp -d)
   '';
 
-  disabledTests = [
-    # Disable failing test with Click >= v8.2.0
-    "test_patch_get_click_type"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # Requires network access
     "test_authenticator_login_with_any"
     "test_client_auth_method"
