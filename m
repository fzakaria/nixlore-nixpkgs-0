From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dissononce: use pytestCheckHook
Date: Sun, 30 Aug 2026 12:42:29 +0000
Message-ID: <558009.patch.2264e8d10ce9@nixpkgs.nixlore.dev>
In-Reply-To: <558009@nixpkgs.nixlore.dev>
References: <558009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558009/commits/2264e8d10ce9e19106683dc67637f70f96a1277d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dissononce/default.nix           | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dissononce/default.nix b/pkgs/development/python-modules/dissononce/default.nix
index 66ecae426565..271244054cbb 100644
--- a/pkgs/development/python-modules/dissononce/default.nix
+++ b/pkgs/development/python-modules/dissononce/default.nix
@@ -3,7 +3,8 @@
   fetchFromGitHub,
   lib,
   setuptools,
-  pytest,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
   cryptography,
   transitions,
 }:
@@ -24,16 +25,16 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytest ];
-  checkPhase = ''
-    HOME=$(mktemp -d) py.test tests/
-  '';
-
   dependencies = [
     cryptography
     transitions
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
   pythonImportsCheck = [ "dissononce" ];
 
   meta = {
