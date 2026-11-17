From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.boltons: 25.0.0 -> 26.2.0
Date: Tue, 17 Nov 2026 09:43:29 +0000
Message-ID: <589427.patch.1ba3567faf26@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/1ba3567faf26a8d7cb899fa0ab7ba2903aae9cf5
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mahmoud/boltons/blob/26.2.0/CHANGELOG.md
---
 .../python-modules/boltons/default.nix          | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
index c186017c9c13..5910fbf10c14 100644
--- a/pkgs/development/python-modules/boltons/default.nix
+++ b/pkgs/development/python-modules/boltons/default.nix
@@ -2,32 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  flit-core,
+  flit-core_3,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "boltons";
-  version = "25.0.0";
+  version = "26.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mahmoud";
     repo = "boltons";
     tag = version;
-    hash = "sha256-kBOU17/jRRAGb4MGawY0PY31OJf5arVz+J7xGBoMBkg=";
+    hash = "sha256-V6Kdamn2HHOjucKGrjCqjE/xExCJmyUAE11YwLjOkzI=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pytest9-compat.patch";
-      url = "https://github.com/mahmoud/boltons/commit/a2af58548936c51a3d859f780e54ba170a6829bb.patch";
-      hash = "sha256-NRjfEKb0doJEtS5GyrF0dJYYr2u+ukogfUmmVnsHAwM=";
-    })
-  ];
-
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
