From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.python-ipmi: modernize
Date: Thu, 11 Dec 2025 11:09:44 +0000
Message-ID: <469871.patch.02838a7ce7f2@nixpkgs.nixlore.dev>
In-Reply-To: <469871@nixpkgs.nixlore.dev>
References: <469871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469871/commits/02838a7ce7f2ddd9715063236d283f92a7815561
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ipmi/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-ipmi/default.nix b/pkgs/development/python-modules/python-ipmi/default.nix
index 286c450d9614..549ea21dc74d 100644
--- a/pkgs/development/python-modules/python-ipmi/default.nix
+++ b/pkgs/development/python-modules/python-ipmi/default.nix
@@ -25,17 +25,15 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pyipmi" ];
 
   meta = {
     description = "Python IPMI Library";
-    mainProgram = "ipmitool.py";
     homepage = "https://github.com/kontron/python-ipmi";
-    license = with lib.licenses; [ lgpl2Plus ];
+    license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ipmitool.py";
   };
 }
