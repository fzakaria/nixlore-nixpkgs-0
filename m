From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nethsm: 2.0.1 -> 2.1.1
Date: Fri, 29 May 2026 23:04:42 +0000
Message-ID: <525763.patch.a56b24f8d81d@nixpkgs.nixlore.dev>
In-Reply-To: <525763@nixpkgs.nixlore.dev>
References: <525763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525763/commits/a56b24f8d81d1495dce1584a6be0c93a66fce85b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nethsm-sdk-py/releases/tag/v2.1.0
https://github.com/Nitrokey/nethsm-sdk-py/releases/tag/v2.1.1
(cherry picked from commit d1969fca9eabb20a4697b488e6d93cf55556d2d7)
---
 pkgs/development/python-modules/nethsm/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/nethsm/default.nix b/pkgs/development/python-modules/nethsm/default.nix
index d67f4df89645..181bf074437e 100644
--- a/pkgs/development/python-modules/nethsm/default.nix
+++ b/pkgs/development/python-modules/nethsm/default.nix
@@ -3,10 +3,8 @@
   buildPythonPackage,
   certifi,
   cryptography,
-  docker,
   fetchFromGitHub,
-  flit-core,
-  podman,
+  poetry-core,
   pycryptodome,
   pytestCheckHook,
   python-dateutil,
@@ -16,19 +14,19 @@
 
 buildPythonPackage rec {
   pname = "nethsm";
-  version = "2.0.1";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nethsm-sdk-py";
     tag = "v${version}";
-    hash = "sha256-wqnyI6QmsBfQW7NbJrk92Ufw0+IFmc8/0ZsUp5XswYw=";
+    hash = "sha256-1bU3C8dlErDpHQIqsEabi92VPC91/wTNvZnx2dDHcmw=";
   };
 
   pythonRelaxDeps = true;
 
-  build-system = [ flit-core ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     certifi
@@ -39,8 +37,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    docker
-    podman
     pycryptodome
     pytestCheckHook
   ];
