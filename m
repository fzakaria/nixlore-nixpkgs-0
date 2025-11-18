From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.total-connect-client: 2025.5 -> 2025.8
Date: Tue, 18 Nov 2025 18:20:30 +0000
Message-ID: <462961.patch.f2afd00f3ed5@nixpkgs.nixlore.dev>
In-Reply-To: <462961@nixpkgs.nixlore.dev>
References: <462961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462961/commits/f2afd00f3ed509716cdaf91608221dd6f1a5ddb9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/craigjmidwinter/total-connect-client/compare/2025.5...2025.8

Changelog: https://github.com/craigjmidwinter/total-connect-client/releases/tag/2025.8
---
 .../python-modules/total-connect-client/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/total-connect-client/default.nix b/pkgs/development/python-modules/total-connect-client/default.nix
index 5f61748dc1fc..c273cdd59cb1 100644
--- a/pkgs/development/python-modules/total-connect-client/default.nix
+++ b/pkgs/development/python-modules/total-connect-client/default.nix
@@ -5,39 +5,32 @@
   pycryptodome,
   pyjwt,
   pytestCheckHook,
-  pythonOlder,
   requests-mock,
   requests-oauthlib,
   setuptools,
-  zeep,
 }:
 
 buildPythonPackage rec {
   pname = "total-connect-client";
-  version = "2025.5";
+  version = "2025.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "craigjmidwinter";
     repo = "total-connect-client";
     tag = version;
-    hash = "sha256-xVpR5gd185eZBoqUhVVcFGPbPFjCavwOZP7yFObzGic=";
+    hash = "sha256-rfU772UAXd76q/1ewEpsScGOLwJ5r3knYsArYVHKd/s=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "pycryptodome" ];
-
   dependencies = [
     pycryptodome
-    pyjwt
     requests-oauthlib
-    zeep
   ];
 
   nativeCheckInputs = [
+    pyjwt
     pytestCheckHook
     requests-mock
   ];
