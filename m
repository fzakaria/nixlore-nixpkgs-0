From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.zammad-py: 3.2.0 -> 3.2.1
Date: Thu, 19 Feb 2026 17:08:12 +0000
Message-ID: <492178.patch.6a347dd8a282@nixpkgs.nixlore.dev>
In-Reply-To: <492178@nixpkgs.nixlore.dev>
References: <492178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492178/commits/6a347dd8a28234fdaf7ebfb737380a0ab95182ee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/joeirimpan/zammad_py/blob/v3.2.1/HISTORY.md
---
 .../python-modules/zammad-py/default.nix          | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zammad-py/default.nix b/pkgs/development/python-modules/zammad-py/default.nix
index 656c153ac682..b7249c9b4416 100644
--- a/pkgs/development/python-modules/zammad-py/default.nix
+++ b/pkgs/development/python-modules/zammad-py/default.nix
@@ -7,16 +7,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zammad-py";
-  version = "3.2.0";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joeirimpan";
     repo = "zammad_py";
-    tag = "v${version}";
-    hash = "sha256-gU5OA5m8X03GM7ImXZZVLkEyoAXRCoFskfop8oXJFH0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-idPT3H2mlHoC8gHAQHOAcQJKciPZyagVEmojcKbj8ls=";
   };
 
   build-system = [
@@ -37,6 +37,9 @@ buildPythonPackage rec {
     "test_tickets"
     "test_groups"
     "test_pagination"
+    "test_knowledge_bases"
+    "test_knowledge_bases_answers"
+    "test_knowledge_bases_categories"
   ];
 
   pythonImportsCheck = [
@@ -44,10 +47,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/joeirimpan/zammad_py/blob/${src.tag}/HISTORY.rst";
+    changelog = "https://github.com/joeirimpan/zammad_py/blob/${finalAttrs.src.tag}/HISTORY.md";
     description = "Python API client for accessing zammad REST API";
     homepage = "https://github.com/joeirimpan/zammad_py";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
