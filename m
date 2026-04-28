From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bravado-core: 6.6.1 -> 6.3.1
Date: Tue, 28 Apr 2026 00:03:29 +0000
Message-ID: <514255.patch.6a963272afdc@nixpkgs.nixlore.dev>
In-Reply-To: <514255@nixpkgs.nixlore.dev>
References: <514255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514255/commits/6a963272afdca8e3c26c5ee0fe8505624afa8e26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bravado-core/default.nix       | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
index a402a1defbf6..1ba87cf8320f 100644
--- a/pkgs/development/python-modules/bravado-core/default.nix
+++ b/pkgs/development/python-modules/bravado-core/default.nix
@@ -21,19 +21,19 @@
 
 buildPythonPackage rec {
   pname = "bravado-core";
-  version = "6.6.1";
+  version = "6.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Yelp";
     repo = "bravado-core";
     rev = "v${version}";
-    hash = "sha256-kyHmZNPl5lLKmm5i3TSi8Tfi96mQHqaiyBfceBJcOdw=";
+    hash = "sha256-tMrGNezHtmSwuZOdTI+dMIFZ8SWi38LoOWevdwHcKr8=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jsonref
     jsonschema # jsonschema[format-nongpl]
     python-dateutil
@@ -47,9 +47,10 @@ buildPythonPackage rec {
   ]
   ++ jsonschema.optional-dependencies.format-nongpl;
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  checkInputs = [ mock ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+  ];
 
   pythonImportsCheck = [ "bravado_core" ];
 
