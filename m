From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepsecrets: 1.0.6 -> 2.3.0
Date: Sun, 15 Nov 2026 10:55:33 +0000
Message-ID: <588547.patch.9284dcf1093e@nixpkgs.nixlore.dev>
In-Reply-To: <588547@nixpkgs.nixlore.dev>
References: <588547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588547/commits/9284dcf1093ea1fb65490a27be46b6b12bdb347e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ntoskernel/deepsecrets/releases/tag/v2.3.0
---
 pkgs/by-name/de/deepsecrets/package.nix | 27 +++++++++++++------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/de/deepsecrets/package.nix b/pkgs/by-name/de/deepsecrets/package.nix
index c3ecf582fa9b..b23e8a7dd876 100644
--- a/pkgs/by-name/de/deepsecrets/package.nix
+++ b/pkgs/by-name/de/deepsecrets/package.nix
@@ -7,32 +7,32 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "deepsecrets";
-  version = "1.0.6";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "avito-tech";
+    owner = "ntoskernel";
     repo = "deepsecrets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VfIsPgStHcIYGbfrOs1mvgoq0ZoVSZwILFVBeMt/5Jc=";
+    hash = "sha256-9iO6l+2LkR4o2/ssmb8IrApfaKdBg5pdIGhXqrVa1WU=";
   };
 
-  pythonRelaxDeps = [
-    "pyyaml"
-    "regex"
-    "mmh3"
-  ];
+  pythonRelaxDeps = true;
 
   build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
-    dotwiz
+    aenum
+    jschema-to-python
     mmh3
     ordered-set
-    pydantic_1
+    puppetparser
+    pydantic
     pygments
     pyyaml
     regex
+    rich
+    sarif-om
   ];
 
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
@@ -41,15 +41,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # assumes package is built in /app (docker?), and not /build/${finalAttrs.src.name} (nix sandbox)
     "test_1_cli"
     "test_config"
-    "test_basic_info"
+    "test_a_long_tmpdir_no_longer_breaks_the_manager_or_the_forkserver"
+    "test_stop_forkserver_accounts_the_workers_and_never_hangs"
   ];
 
   pythonImportsCheck = [ "deepsecrets" ];
 
   meta = {
     description = "Secrets scanner that understands code";
-    homepage = "https://github.com/avito-tech/deepsecrets";
-    changelog = "https://github.com/avito-tech/deepsecrets/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/ntoskernel/deepsecrets";
+    changelog = "https://github.com/ntoskernel/deepsecrets/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "deepsecrets";
