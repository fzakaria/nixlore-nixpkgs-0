From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-markdown-docs: 0.5.1 -> 0.9.1
Date: Wed, 28 Jan 2026 22:27:33 +0000
Message-ID: <484810.c3814254480@nixpkgs.nixlore.dev>
In-Reply-To: <484810@nixpkgs.nixlore.dev>
References: <484810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484810#issuecomment-3814254480
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/python-modules/pytest-markdown-docs/default.nix b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
index 8b81957e78e1..e259c154f5e2 100644
--- a/pkgs/development/python-modules/pytest-markdown-docs/default.nix
+++ b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
@@ -12,6 +12,7 @@
   # tests
   pytest,
   pytestCheckHook,
+  mdit-py-plugins,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -38,11 +39,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pytest_markdown_docs" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    # AssertionError: assert {'errors': 1,...pped': 0, ...} == {'errors': 0,...pped': 0, ...}
-    "test_admonition_markdown_text_file"
+  nativeCheckInputs = [
+    pytestCheckHook
+    mdit-py-plugins
   ];
 
   meta = {
```
