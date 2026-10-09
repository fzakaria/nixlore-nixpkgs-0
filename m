From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-fsutil: 0.17.0 -> 0.18.0
Date: Fri, 09 Oct 2026 05:57:30 +0000
Message-ID: <572014.patch.7aeba7bc846b@nixpkgs.nixlore.dev>
In-Reply-To: <572014@nixpkgs.nixlore.dev>
References: <572014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572014/commits/7aeba7bc846bcbacfe3ac1a44d7f98c69e90b659
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fabiocaccamo/python-fsutil/blob/0.18.0/CHANGELOG.md
---
 .../python-modules/python-fsutil/default.nix       | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-fsutil/default.nix b/pkgs/development/python-modules/python-fsutil/default.nix
index 4f21bfe09bb1..678d653df405 100644
--- a/pkgs/development/python-modules/python-fsutil/default.nix
+++ b/pkgs/development/python-modules/python-fsutil/default.nix
@@ -3,27 +3,35 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  pyyaml,
   requests,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-fsutil";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "python-fsutil";
     tag = finalAttrs.version;
-    hash = "sha256-HQdQwPfMXTXSP9v/VF5fy3DicWm562V/KxxaO85nQ0c=";
+    hash = "sha256-i8kHB8kKS9pvBazztUBvn0MVLWkhP+q3V0qizW8BRo8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ requests ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    yaml = [ pyyaml ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   disabledTests = [
     # Tests require network access
