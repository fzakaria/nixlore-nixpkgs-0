From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tika: enable tests
Date: Sun, 06 Sep 2026 13:57:04 +0000
Message-ID: <560555.patch.636ba822feec@nixpkgs.nixlore.dev>
In-Reply-To: <560555@nixpkgs.nixlore.dev>
References: <560555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560555/commits/636ba822feec7429187bec1bda32b6b79053b76b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tika/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tika/default.nix b/pkgs/development/python-modules/tika/default.nix
index 68ef8027ca24..35d720eb4cea 100644
--- a/pkgs/development/python-modules/tika/default.nix
+++ b/pkgs/development/python-modules/tika/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   pyyaml,
   requests,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -26,8 +27,13 @@ buildPythonPackage (finalAttrs: {
     requests
   ];
 
-  # Requires network
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Only test that does not require network
+  enabledTestPaths = [
+    "tika/tests/test_from_file_service.py::CreateTest::test_remote_endpoint"
+  ];
+
   pythonImportsCheck = [ "tika" ];
 
   meta = {
