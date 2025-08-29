From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plum-py: 0.8.6 -> 0.8.7
Date: Fri, 29 Aug 2025 22:00:59 +0000
Message-ID: <438398.patch.f5a072ab53af@nixpkgs.nixlore.dev>
In-Reply-To: <438398@nixpkgs.nixlore.dev>
References: <438398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438398/commits/f5a072ab53afa9bd5c476f4ea0f2f2846badb135
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plum-py/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/plum-py/default.nix b/pkgs/development/python-modules/plum-py/default.nix
index 9c2fb7d77247..c7c7a0589e57 100644
--- a/pkgs/development/python-modules/plum-py/default.nix
+++ b/pkgs/development/python-modules/plum-py/default.nix
@@ -5,20 +5,21 @@
   fetchFromGitLab,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "plum-py";
-  version = "0.8.6";
-  format = "setuptools";
+  version = "0.8.7";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitLab {
     owner = "dangass";
     repo = "plum";
-    rev = "refs/tags/${version}";
-    hash = "sha256-gZSRqijKdjqOZe1+4aeycpCPsh6HC5sRbyVjgK+g4wM=";
+    tag = version;
+    hash = "sha256-q9UNRZYBLBm0mf/r3cktGnGG9LzmTDrSVgXDgGDBMok=";
   };
 
   postPatch = ''
@@ -26,6 +27,10 @@ buildPythonPackage rec {
     sed -i "/python_requires =/d" setup.cfg
   '';
 
+  build-system = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
     baseline
     pytestCheckHook
