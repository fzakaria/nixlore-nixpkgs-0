From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pysmartapp: modernize
Date: Sun, 23 Nov 2025 11:19:37 +0000
Message-ID: <464234.patch.2c1ab9196338@nixpkgs.nixlore.dev>
In-Reply-To: <464234@nixpkgs.nixlore.dev>
References: <464234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464234/commits/2c1ab9196338cf9ec9b59f8723517f2625df3163
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysmartapp/default.nix        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pysmartapp/default.nix b/pkgs/development/python-modules/pysmartapp/default.nix
index 3214c7965e38..dadb967efced 100644
--- a/pkgs/development/python-modules/pysmartapp/default.nix
+++ b/pkgs/development/python-modules/pysmartapp/default.nix
@@ -5,24 +5,24 @@
   httpsig,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pysmartapp";
   version = "0.3.5";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andrewsayre";
     repo = "pysmartapp";
-    rev = version;
+    tag = version;
     hash = "sha256-RiRGOO5l5hcHllyDDGLtQHr51JOTZhAa/wK8BfMqmAY=";
   };
 
-  propagatedBuildInputs = [ httpsig ];
+  build-system = [ setuptools ];
+
+  dependencies = [ httpsig ];
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python implementation to work with SmartApp lifecycle events";
     homepage = "https://github.com/andrewsayre/pysmartapp";
-    changelog = "https://github.com/andrewsayre/pysmartapp/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/andrewsayre/pysmartapp/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
