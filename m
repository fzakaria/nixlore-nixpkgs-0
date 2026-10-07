From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.typer-config: migrate to finalAttrs
Date: Wed, 07 Oct 2026 18:12:34 +0000
Message-ID: <571450.patch.606e87e53b0f@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/606e87e53b0fccb2d5e1c7704d0d2efb996f0a62
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typer-config/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/typer-config/default.nix b/pkgs/development/python-modules/typer-config/default.nix
index 6b51c17cf31e..3542e715fa5d 100644
--- a/pkgs/development/python-modules/typer-config/default.nix
+++ b/pkgs/development/python-modules/typer-config/default.nix
@@ -12,7 +12,7 @@
   uv-build,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "typer-config";
   version = "1.5.1";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "maxb2";
     repo = "typer-config";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-gWe4Eo4WyjpQ3ZHzp1sIIo0L/EfnZMwR6EKfPtYSKuY=";
   };
 
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     pytestCheckHook
     schema
   ]
-  ++ lib.flatten (builtins.attrValues optional-dependencies);
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "typer_config" ];
 
@@ -61,8 +61,8 @@ buildPythonPackage rec {
   meta = {
     description = "Utilities for working with configuration files in typer CLIs";
     homepage = "https://github.com/maxb2/typer-config";
-    changelog = "https://github.com/maxb2/typer-config/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/maxb2/typer-config/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
