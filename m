From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyinfra: 3.4.1 -> 3.6
Date: Tue, 13 Jan 2026 16:31:50 +0000
Message-ID: <479736.patch.d109b96e41c3@nixpkgs.nixlore.dev>
In-Reply-To: <479736@nixpkgs.nixlore.dev>
References: <479736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479736/commits/d109b96e41c3de8b4822c062c68e6ea219c68501
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Fizzadar/pyinfra/compare/v3.4.1...v3.6

Changelog: https://github.com/Fizzadar/pyinfra/blob/v3.6/CHANGELOG.md
---
 .../python-modules/pyinfra/default.nix        | 46 ++++++++++++++-----
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index a73a8d10b9b5..6eda1baa56b8 100644
--- a/pkgs/development/python-modules/pyinfra/default.nix
+++ b/pkgs/development/python-modules/pyinfra/default.nix
@@ -4,33 +4,54 @@
   click,
   distro,
   fetchFromGitHub,
+  fetchpatch,
+  freezegun,
   gevent,
-  importlib-metadata,
+  hatchling,
   jinja2,
   packaging,
   paramiko,
+  pydantic,
+  pyinfra-testgen,
+  pytest-testinfra,
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
-  pywinrm,
-  setuptools,
   typeguard,
   typing-extensions,
+  uv-dynamic-versioning,
 }:
 
 buildPythonPackage rec {
   pname = "pyinfra";
-  version = "3.4.1";
+  version = "3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Fizzadar";
     repo = "pyinfra";
     tag = "v${version}";
-    hash = "sha256-7bNkDm5SyIgVkrGQ95/q7AiY/JnxtWx+jkDO/rJQ2WQ=";
+    hash = "sha256-CTeGn9aN5voyCUL5LuTErLgTgC1Z/qTS7SB9TNfq7mc=";
   };
 
-  build-system = [ setuptools ];
+  patches = [
+    # paramiko v4 compat
+    # https://github.com/pyinfra-dev/pyinfra/pull/1525
+    (fetchpatch {
+      name = "remove-DSSKey.patch";
+      url = "https://github.com/pyinfra-dev/pyinfra/commit/a655bdf425884055145cfd0011c3b444c9a3ada2.patch";
+      hash = "sha256-puHcA4+KigltCL2tUYRMc9OT3kxvTeW77bbFbxgkcTs=";
+    })
+  ];
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  pythonRelaxDeps = [
+    "paramiko"
+  ];
 
   dependencies = [
     click
@@ -39,15 +60,18 @@ buildPythonPackage rec {
     jinja2
     packaging
     paramiko
+    pydantic
     python-dateutil
-    pywinrm
-    setuptools
     typeguard
   ]
-  ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ]
-  ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    freezegun
+    pyinfra-testgen
+    pytest-testinfra
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "pyinfra" ];
 
