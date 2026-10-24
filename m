From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tika: fix enabledTestPaths
Date: Sat, 24 Oct 2026 10:20:33 +0000
Message-ID: <578263.patch.f85ffeb19716@nixpkgs.nixlore.dev>
In-Reply-To: <578263@nixpkgs.nixlore.dev>
References: <578263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578263/commits/f85ffeb19716cc43bb81a76173f16fb1d57b35b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tika/default.nix b/pkgs/development/python-modules/tika/default.nix
index 9563fab4ca8b..717cfbaaa771 100644
--- a/pkgs/development/python-modules/tika/default.nix
+++ b/pkgs/development/python-modules/tika/default.nix
@@ -29,9 +29,9 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Only test that does not require network
   enabledTestPaths = [
-    "tika/tests/test_from_file_service.py::CreateTest::test_remote_endpoint"
+    # Only test that does not require network
+    "tests/test_from_file_service.py::test_remote_endpoint"
   ];
 
   pythonImportsCheck = [ "tika" ];
