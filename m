From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.django-lasuite: 0.0.18 -> 0.0.22
Date: Sat, 13 Dec 2025 00:25:14 +0000
Message-ID: <470306.patch.dd70aac7b363@nixpkgs.nixlore.dev>
In-Reply-To: <470306@nixpkgs.nixlore.dev>
References: <470306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470306/commits/dd70aac7b363c67bc33acb37a18400f96a2ae392
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/suitenumerique/django-lasuite/blob/v0.0.22/CHANGELOG.md
(cherry picked from commit 62db788bac60650f38f5022624e51ca1bd036d1e)
---
 .../python-modules/django-lasuite/default.nix  | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-lasuite/default.nix b/pkgs/development/python-modules/django-lasuite/default.nix
index 753eceb4ce50..e571f8b42ac2 100644
--- a/pkgs/development/python-modules/django-lasuite/default.nix
+++ b/pkgs/development/python-modules/django-lasuite/default.nix
@@ -15,20 +15,21 @@
   pytest-django,
   responses,
   celery,
+  freezegun,
   pytestCheckHook,
   nixosTests,
 }:
 
 buildPythonPackage rec {
   pname = "django-lasuite";
-  version = "0.0.18";
+  version = "0.0.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "django-lasuite";
     tag = "v${version}";
-    hash = "sha256-kXRaoVOyabGPCnO8uyWHbpE0zOIYZkHcqmWNSz0BHZY=";
+    hash = "sha256-T9FLxgWePifYIiD2Ivbfir2dlpUvZl2jj8y86VbxVDk=";
   };
 
   build-system = [ hatchling ];
@@ -44,15 +45,22 @@ buildPythonPackage rec {
     requests-toolbelt
   ];
 
+  optional-dependencies = lib.fix (self: {
+    all = with self; configuration ++ malware_detection;
+    configuration = [ django-configurations ];
+    malware_detection = [ celery ];
+  });
+
   pythonRelaxDeps = true;
 
   nativeCheckInputs = [
-    celery
+    factory-boy
+    freezegun
     pytestCheckHook
     pytest-django
-    factory-boy
     responses
-  ];
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
 
   preCheck = ''
     export PYTHONPATH=tests:$PYTHONPATH
