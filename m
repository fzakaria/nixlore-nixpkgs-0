From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.typer-config: migrate to finalAttrs
Date: Tue, 18 Aug 2026 19:11:49 +0000
Message-ID: <554025.patch.28823ed957aa@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/28823ed957aa257f23c158c5a759ab28deca7721
X-GitHub-Login: dotlambda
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
