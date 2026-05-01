From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meraki: 2.1.0 -> 3.0.1
Date: Fri, 01 May 2026 21:37:08 +0000
Message-ID: <515624.patch.24a914f85988@nixpkgs.nixlore.dev>
In-Reply-To: <515624@nixpkgs.nixlore.dev>
References: <515624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515624/commits/24a914f85988febfa2e851906a652528ff252169
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meraki/default.nix         | 24 ++++---------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index b2f2b45da6fa..17e0cf792e6a 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -3,43 +3,29 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  jinja2,
-  poetry-core,
-  pytest,
+  hatchling,
   requests,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "meraki";
-  version = "2.1.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meraki";
     repo = "dashboard-api-python";
     tag = version;
-    hash = "sha256-B9eda7ccpCRGuBB2XfRI/Fz+MVBUIjFZzHYWfckQT2g=";
+    hash = "sha256-XP0wvq9CoUpjGsIKmzgLrAmxhJ0F2mHDXJZdeU+AEkE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=78.1.1,<79.0.0" "setuptools"
-  '';
+  pythonRelaxDeps = [ "aiohttp" ];
 
-  pythonRelaxDeps = [
-    "pytest"
-    "setuptools"
-  ];
-
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
-    jinja2
-    pytest
     requests
-    setuptools
   ];
 
   # All tests require an API key
