From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imapclient: 4.1.0 -> 4.3.0
Date: Thu, 19 Nov 2026 06:34:40 +0000
Message-ID: <590243.patch.a378ff3641e2@nixpkgs.nixlore.dev>
In-Reply-To: <590243@nixpkgs.nixlore.dev>
References: <590243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590243/commits/a378ff3641e2402e4ab446a1dbd69a4e2eee593b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mjs/imapclient/compare/4.1.0...4.3.0

Changelog: https://github.com/mjs/imapclient/releases/tag/4.3.0
---
 pkgs/development/python-modules/imapclient/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imapclient/default.nix b/pkgs/development/python-modules/imapclient/default.nix
index 4883f718a4c7..d080303d9d8c 100644
--- a/pkgs/development/python-modules/imapclient/default.nix
+++ b/pkgs/development/python-modules/imapclient/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "imapclient";
-  version = "4.1.0";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjs";
     repo = "imapclient";
     tag = finalAttrs.version;
-    hash = "sha256-ISlu27FRFHNvPaMyvtCY3izwYDx9Vd5BXTWjklZ5+ZE=";
+    hash = "sha256-tKlqzUHvvC27Nbv1Go2MJd424JDLUpg5PAnYryl2G+o=";
   };
 
   build-system = [ setuptools ];
@@ -29,6 +29,11 @@ buildPythonPackage (finalAttrs: {
     unset NIX_SSL_CERT_FILE
   '';
 
+  disabledTests = [
+    # only works on Python < 3.11
+    "test_python_38_rejects_connect_timeout"
+  ];
+
   pythonImportsCheck = [
     "imapclient"
     "imapclient.response_types"
