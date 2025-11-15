From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tautulli: fix build by removing unused import
Date: Sat, 15 Nov 2025 06:57:00 +0000
Message-ID: <461834.patch.0ba7d725da45@nixpkgs.nixlore.dev>
In-Reply-To: <461834@nixpkgs.nixlore.dev>
References: <461834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461834/commits/0ba7d725da45db1119ddd33c9fb9b5b2c2f25e29
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytautulli/default.nix          | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytautulli/default.nix b/pkgs/development/python-modules/pytautulli/default.nix
index 8c3cef709321..5effb6abc2e5 100644
--- a/pkgs/development/python-modules/pytautulli/default.nix
+++ b/pkgs/development/python-modules/pytautulli/default.nix
@@ -6,15 +6,13 @@
   fetchFromGitHub,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pytautulli";
   version = "23.1.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ludeeus";
@@ -32,9 +30,15 @@ buildPythonPackage rec {
     # yarl 1.9.4 requires ports to be ints
     substituteInPlace pytautulli/models/host_configuration.py \
       --replace-fail "str(self.port)" "int(self.port)"
+
+    # https://github.com/ludeeus/pytautulli/pull/44
+    substituteInPlace pytautulli/decorator.py \
+      --replace-fail "import async_timeout" ""
   '';
 
-  propagatedBuildInputs = [ aiohttp ];
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
