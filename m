From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mistralclient: 5.4.0 -> 6.0.0
Date: Wed, 03 Sep 2025 20:28:37 +0000
Message-ID: <439968.patch.34d0503ea9c7@nixpkgs.nixlore.dev>
In-Reply-To: <439968@nixpkgs.nixlore.dev>
References: <439968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439968/commits/34d0503ea9c73835568ac5498e6034349b9746a5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-mistralclient/default.nix           | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-mistralclient/default.nix b/pkgs/development/python-modules/python-mistralclient/default.nix
index e4af29877349..4b43ff247fde 100644
--- a/pkgs/development/python-modules/python-mistralclient/default.nix
+++ b/pkgs/development/python-modules/python-mistralclient/default.nix
@@ -2,10 +2,10 @@
   lib,
   buildPythonPackage,
   cliff,
-  fetchFromGitea,
+  fetchFromGitHub,
   keystoneauth1,
   openstackdocstheme,
-  os-client-config,
+  openstacksdk,
   osc-lib,
   oslo-i18n,
   oslo-serialization,
@@ -13,7 +13,6 @@
   oslotest,
   osprofiler,
   pbr,
-  pythonOlder,
   pyyaml,
   requests-mock,
   requests,
@@ -27,17 +26,14 @@
 
 buildPythonPackage rec {
   pname = "python-mistralclient";
-  version = "5.4.0";
+  version = "6.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitea {
-    domain = "opendev.org";
+  src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-mistralclient";
-    rev = version;
-    hash = "sha256-c1kMDyRNMZKnDvL993WvZSsjkXgYLM2+9KBmF+I4vnM=";
+    tag = version;
+    hash = "sha256-zdCqBua6S+a7iS3VzELM02oJKwLlI24tHWfx4Pt3nQw=";
   };
 
   env.PBR_VERSION = version;
@@ -69,7 +65,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    os-client-config
+    openstacksdk
     oslotest
     osprofiler
     requests-mock
