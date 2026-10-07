From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.j2lint: 1.2.0 -> 1.3.0
Date: Wed, 07 Oct 2026 18:12:55 +0000
Message-ID: <571450.patch.9bb9aab8bb1e@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/9bb9aab8bb1edccedc87e53190745a41433eaebd
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aristanetworks/j2lint/releases/tag/v1.3.0
---
 pkgs/development/python-modules/j2lint/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/j2lint/default.nix b/pkgs/development/python-modules/j2lint/default.nix
index 00c0f0a57b91..e8bdbb3d4d2a 100644
--- a/pkgs/development/python-modules/j2lint/default.nix
+++ b/pkgs/development/python-modules/j2lint/default.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   jinja2,
   lib,
-  nix-update-script,
   pytest-cov-stub,
   pytestCheckHook,
   rich,
@@ -16,6 +15,7 @@ buildPythonPackage rec {
   pname = "j2lint";
   version = "1.3.0";
   pyproject = true;
+
   src = fetchFromGitHub {
     owner = "aristanetworks";
     repo = "j2lint";
@@ -24,6 +24,7 @@ buildPythonPackage rec {
   };
 
   build-system = [ setuptools ];
+
   dependencies = [
     jinja2
     rich
@@ -34,14 +35,17 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytestCheckHook
     versionCheckHook
+    typing-extensions
   ];
 
-  passthru.updateScript = nix-update-script { };
+  pythonImportsCheck = [ "j2lint" ];
 
   meta = {
-    homepage = "https://github.com/aristanetworks/j2lint";
     description = "Jinja2 Linter CLI";
+    homepage = "https://github.com/aristanetworks/j2lint";
+    changelog = "https://github.com/aristanetworks/j2lint/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ polyfloyd ];
+    mainProgram = "j2lint";
   };
 }
