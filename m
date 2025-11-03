From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinxcontrib-mermaid: init at 1.0.0
Date: Mon, 03 Nov 2025 07:04:32 +0000
Message-ID: <457940.c3479169198@nixpkgs.nixlore.dev>
In-Reply-To: <457940@nixpkgs.nixlore.dev>
References: <457940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457940#issuecomment-3479169198
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
--- i/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
+++ w/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
@@ -7,7 +7,7 @@
   setuptools,
   defusedxml,
   myst-parser,
-  pytest,
+  pytestCheckHook,
   ruff,
 }:

@@ -34,12 +34,13 @@ buildPythonPackage rec {
     test = [
       defusedxml
       myst-parser
-      pytest
       ruff
       sphinx
     ];
   };

+  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.test;
+
   pythonImportsCheck = [ "sphinxcontrib.mermaid" ];

   meta = {
```
