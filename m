From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meraki: 2.1.0 -> 2.2.0
Date: Sun, 29 Mar 2026 20:38:13 +0000
Message-ID: <504801.patch.01635e3385bf@nixpkgs.nixlore.dev>
In-Reply-To: <504801@nixpkgs.nixlore.dev>
References: <504801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504801/commits/01635e3385bfbb3f8ffc7bfc53c64a9fd54625d2
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meraki/default.nix         | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index b2f2b45da6fa..acbecd0a73fe 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -8,23 +8,25 @@
   pytest,
   requests,
   setuptools,
+  wheel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "meraki";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meraki";
     repo = "dashboard-api-python";
-    tag = version;
-    hash = "sha256-B9eda7ccpCRGuBB2XfRI/Fz+MVBUIjFZzHYWfckQT2g=";
+    tag = finalAttrs.version;
+    hash = "sha256-+PlNTlN+fNFdCqyVRZuU+mN1G2cLdlHs2jJJs0PODFI=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=78.1.1,<79.0.0" "setuptools"
+      --replace-fail "setuptools>=78.1.1,<79.0.0" "setuptools" \
+      --replace-fail "wheel>=0.46.2" "wheel"
   '';
 
   pythonRelaxDeps = [
@@ -32,7 +34,11 @@ buildPythonPackage rec {
     "setuptools"
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [
+    poetry-core
+    setuptools
+    wheel
+  ];
 
   dependencies = [
     aiohttp
@@ -50,8 +56,8 @@ buildPythonPackage rec {
   meta = {
     description = "Cisco Meraki cloud-managed platform dashboard API python library";
     homepage = "https://github.com/meraki/dashboard-api-python";
-    changelog = "https://github.com/meraki/dashboard-api-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/meraki/dashboard-api-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dylanmtaylor ];
   };
-}
+})
