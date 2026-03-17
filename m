From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.asyncstdlib: 3.13.1 -> 3.13.3
Date: Tue, 17 Mar 2026 18:27:48 +0000
Message-ID: <500783.patch.3b8b88c94b0c@nixpkgs.nixlore.dev>
In-Reply-To: <500783@nixpkgs.nixlore.dev>
References: <500783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500783/commits/3b8b88c94b0ce9e0c2e2660dc92c6f5770fbe21e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/maxfischer2781/asyncstdlib/releases/tag/v3.13.3
---
 .../development/python-modules/asyncstdlib/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/asyncstdlib/default.nix b/pkgs/development/python-modules/asyncstdlib/default.nix
index a6a11963e9f5..e0846bd8dd35 100644
--- a/pkgs/development/python-modules/asyncstdlib/default.nix
+++ b/pkgs/development/python-modules/asyncstdlib/default.nix
@@ -5,11 +5,12 @@
   flit-core,
   pytestCheckHook,
   pythonAtLeast,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "asyncstdlib";
-  version = "3.13.1";
+  version = "3.13.3";
   pyproject = true;
 
   # https://github.com/maxfischer2781/asyncstdlib/issues/189
@@ -19,12 +20,15 @@ buildPythonPackage rec {
     owner = "maxfischer2781";
     repo = "asyncstdlib";
     tag = "v${version}";
-    hash = "sha256-U2/LPbg/U6CUB22EpsJHprK2ngjQmZhLtEEuszuzB8Q=";
+    hash = "sha256-3mM97zB/pEw8/kPO6jUL7dz6Q7kVatfsURy+5zSq9Bs=";
   };
 
   build-system = [ flit-core ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    typing-extensions
+  ];
 
   pythonImportsCheck = [ "asyncstdlib" ];
 
