From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.aiosendspin: remove pytest-timeout
Date: Sun, 10 May 2026 18:27:50 +0000
Message-ID: <518790.patch.2c3ae45d4ff2@nixpkgs.nixlore.dev>
In-Reply-To: <518790@nixpkgs.nixlore.dev>
References: <518790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518790/commits/2c3ae45d4ff2568acea7c40504ddb07c18b5eb3a
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timeouts are often too narrow for busy builders making the tests
flaky.
---
 pkgs/development/python-modules/aiosendspin/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 61d956a7c0a7..c56e51a03d3f 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -18,7 +18,6 @@
   # test dependencies
   pytest-aiohttp,
   pytest-cov-stub,
-  pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
 
@@ -44,6 +43,9 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+
+    # too narrow timeouts, so remove pytest-timeout
+    sed -i "/addopts/d" pyproject.toml
   '';
 
   build-system = [
@@ -63,7 +65,6 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytest-aiohttp
     pytest-cov-stub
-    pytest-timeout
     pytest-xdist
     pytestCheckHook
   ];
