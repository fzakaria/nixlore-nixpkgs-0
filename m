From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datamodel-code-generator: fix failing test on Darwin
Date: Wed, 05 Aug 2026 09:16:49 +0000
Message-ID: <549466.patch.64856d04debc@nixpkgs.nixlore.dev>
In-Reply-To: <549466@nixpkgs.nixlore.dev>
References: <549466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549466/commits/64856d04debcb459cfbaeb7957f6fc8b2885714d
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datamodel-code-generator/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 875cb53d382d..4ab9cc01b5a9 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -123,6 +123,9 @@ buildPythonPackage (finalAttrs: {
     "test_type_checking_imports_default_to_runtime_imports_for_modular_pydantic_ruff"
   ];
 
+  # Some of the tests use localhost networking.
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "datamodel_code_generator" ];
 
   meta = {
