From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.dvc: migrate to finalAttrs
Date: Wed, 10 Dec 2025 02:32:16 +0000
Message-ID: <469481.patch.a579bb41646e@nixpkgs.nixlore.dev>
In-Reply-To: <469481@nixpkgs.nixlore.dev>
References: <469481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469481/commits/a579bb41646e6cfd438be2fb2df5d63d9bef3f08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dvc/default.nix            | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/dvc/default.nix b/pkgs/development/python-modules/dvc/default.nix
index 5fd00eb043a4..4a445480798a 100644
--- a/pkgs/development/python-modules/dvc/default.nix
+++ b/pkgs/development/python-modules/dvc/default.nix
@@ -43,7 +43,6 @@
   pydot,
   pygtrie,
   pyparsing,
-  pythonOlder,
   requests,
   rich,
   ruamel-yaml,
@@ -63,17 +62,15 @@
   enableSSH ? false,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc";
   version = "3.66.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "dvc";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-IvO5JEM3P0ggmufrBFv7fUBwoKzNIgWMUnOo31rYJRk=";
   };
 
@@ -135,10 +132,10 @@ buildPythonPackage rec {
     voluptuous
     zc-lockfile
   ]
-  ++ lib.optionals enableGoogle optional-dependencies.gs
-  ++ lib.optionals enableAWS optional-dependencies.s3
-  ++ lib.optionals enableAzure optional-dependencies.azure
-  ++ lib.optionals enableSSH optional-dependencies.ssh;
+  ++ lib.optionals enableGoogle finalAttrs.passthru.optional-dependencies.gs
+  ++ lib.optionals enableAWS finalAttrs.passthru.optional-dependencies.s3
+  ++ lib.optionals enableAzure finalAttrs.passthru.optional-dependencies.azure
+  ++ lib.optionals enableSSH finalAttrs.passthru.optional-dependencies.ssh;
 
   optional-dependencies = {
     azure = [ dvc-azure ];
@@ -165,7 +162,7 @@ buildPythonPackage rec {
   meta = {
     description = "Version Control System for Machine Learning Projects";
     homepage = "https://dvc.org";
-    changelog = "https://github.com/iterative/dvc/releases/tag/${src.tag}";
+    changelog = "https://github.com/iterative/dvc/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       cmcdragonkai
@@ -173,4 +170,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "dvc";
   };
-}
+})
