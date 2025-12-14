From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.withings-sync: 4.2.7 -> 5.3.0
Date: Sun, 14 Dec 2025 15:55:18 +0000
Message-ID: <470775.patch.80c5247578d4@nixpkgs.nixlore.dev>
In-Reply-To: <470775@nixpkgs.nixlore.dev>
References: <470775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470775/commits/80c5247578d4b85e75e9345a4de36249d552971b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jaroslawhartman/withings-sync/releases/tag/v5.3.0
---
 .../python-modules/withings-sync/default.nix  | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/withings-sync/default.nix b/pkgs/development/python-modules/withings-sync/default.nix
index 204ddcdf86d3..210033536aeb 100644
--- a/pkgs/development/python-modules/withings-sync/default.nix
+++ b/pkgs/development/python-modules/withings-sync/default.nix
@@ -3,38 +3,35 @@
   buildPythonPackage,
   fetchFromGitHub,
   garth,
+  importlib-resources,
   lxml,
+  poetry-core,
   python-dotenv,
-  pythonOlder,
   requests,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "withings-sync";
-  version = "4.2.7";
+  version = "5.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "jaroslawhartman";
     repo = "withings-sync";
     tag = "v${version}";
-    hash = "sha256-ySl2nRR8t7c3NhjgjSzLQ+hcJuh+kx5aoaVPJF56HR0=";
+    hash = "sha256-Q9zOXQIdl4jpCK6a5Xp4kZK67MqudX0thDAkRmdL3AQ=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
+    substituteInPlace pyproject.toml \
       --replace-fail "1.0.0.dev1" "${version}"
   '';
 
-  pythonRelaxDeps = true;
-
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     garth
+    importlib-resources
     lxml
     python-dotenv
     requests
@@ -45,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     description = "Synchronisation of Withings weight";
     homepage = "https://github.com/jaroslawhartman/withings-sync";
-    changelog = "https://github.com/jaroslawhartman/withings-sync/releases/tag/v${version}";
+    changelog = "https://github.com/jaroslawhartman/withings-sync/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "withings-sync";
