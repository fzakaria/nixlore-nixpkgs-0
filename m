From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pydantic-extra-types: 2.10.2-> 2.10.5
Date: Tue, 15 Jul 2025 03:03:26 +0000
Message-ID: <425280.patch.3f15dc2704c4@nixpkgs.nixlore.dev>
In-Reply-To: <425280@nixpkgs.nixlore.dev>
References: <425280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425280/commits/3f15dc2704c4b847c7a1d4649f29b2f118ffa493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/pydantic-extra-types/releases/tag/v2.10.3
https://github.com/pydantic/pydantic-extra-types/releases/tag/v2.10.4
https://github.com/pydantic/pydantic-extra-types/releases/tag/v2.10.5
---
 .../pydantic-extra-types/default.nix          | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-extra-types/default.nix b/pkgs/development/python-modules/pydantic-extra-types/default.nix
index 106faf061f62..7ca5fb4a06aa 100644
--- a/pkgs/development/python-modules/pydantic-extra-types/default.nix
+++ b/pkgs/development/python-modules/pydantic-extra-types/default.nix
@@ -5,10 +5,12 @@
   fetchFromGitHub,
   hatchling,
   pydantic,
+  typing-extensions,
   semver,
   pendulum,
   phonenumbers,
   pycountry,
+  pymongo,
   python-ulid,
   pytz,
   pytestCheckHook,
@@ -16,21 +18,21 @@
 
 buildPythonPackage rec {
   pname = "pydantic-extra-types";
-  version = "2.10.2";
+  version = "2.10.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-extra-types";
     tag = "v${version}";
-    hash = "sha256-hjwComN2CQWPnF7frWobxbzN9/ZhHGVSsRHnmAkL6wk=";
+    hash = "sha256-05yGIAgN/sW+Nj7F720ZAHeMz/AyvwHMfzp4OdLREe4=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     pydantic
-    semver
+    typing-extensions
   ];
 
   optional-dependencies = {
@@ -38,20 +40,22 @@ buildPythonPackage rec {
       pendulum
       phonenumbers
       pycountry
+      pymongo
       python-ulid
       pytz
+      semver
     ];
+    phonenumbers = [ phonenumbers ];
+    pycountry = [ pycountry ];
+    semver = [ semver ];
+    python_ulid = [ python-ulid ];
+    pendulum = [ pendulum ];
   };
 
   pythonImportsCheck = [ "pydantic_extra_types" ];
 
   nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.all;
 
-  disabledTests = [
-    # outdated jsonschema fixture
-    "test_json_schema"
-  ];
-
   # PermissionError accessing '/etc/localtime'
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_pendulum_dt.py" ];
 
