From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.python-heatclient: 4.1.0 -> 4.3.0
Date: Wed, 23 Jul 2025 20:31:06 +0000
Message-ID: <427857.patch.b381a5d2f520@nixpkgs.nixlore.dev>
In-Reply-To: <427857@nixpkgs.nixlore.dev>
References: <427857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427857/commits/b381a5d2f5200667cfcdc6dd7ecfab05bd48d108
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-heatclient/compare/4.1.0...4.3.0
---
 .../python-modules/python-heatclient/default.nix    | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
index 125335c312b8..73fce442a20c 100644
--- a/pkgs/development/python-modules/python-heatclient/default.nix
+++ b/pkgs/development/python-modules/python-heatclient/default.nix
@@ -12,11 +12,12 @@
   oslo-utils,
   pbr,
   prettytable,
+  python-openstackclient,
   python-swiftclient,
   pythonOlder,
   pyyaml,
-  requests,
   requests-mock,
+  requests,
   setuptools,
   sphinxHook,
   stestr,
@@ -25,18 +26,20 @@
 
 buildPythonPackage rec {
   pname = "python-heatclient";
-  version = "4.1.0";
+  version = "4.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-1oSZzmcDEwThBbF8M/nvY//axJLyQUxDAVOYIsLr9w0=";
+    pname = "python_heatclient";
+    inherit version;
+    hash = "sha256-itp863fyXw2+OuLjMoowRhrblP+/NrDCqrwszkg7dfA=";
   };
 
   build-system = [
     openstackdocstheme
+    python-openstackclient
     setuptools
     sphinxHook
   ];
