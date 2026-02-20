From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3.pkgs.zarr: use optional-dependencies.test for nativeCheckInputs
Date: Fri, 20 Feb 2026 14:07:37 +0000
Message-ID: <492477.patch.53b55a842af4@nixpkgs.nixlore.dev>
In-Reply-To: <492477@nixpkgs.nixlore.dev>
References: <492477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492477/commits/53b55a842af440f20b6fabd11f96e21661c625e8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existence of several more dependencies triggers `test_regression`
which fail because they require somehow `zarr==2.x`.
---
 pkgs/development/python-modules/zarr/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index 872d764174c8..688e4fd51be6 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -138,16 +138,18 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
-    hypothesis
-    pytest-asyncio
-    pytest-xdist
     pytestCheckHook
-    tomlkit
-  ];
+  ]
+  # Not adding `passthru.optional-dependencies.remote{,_tests}` since the
+  # existence of these Python modules triggers tests that fail in the sandbox
+  # due to failed network requests.
+  ++ finalAttrs.finalPackage.passthru.optional-dependencies.test;
 
   disabledTestPaths = [
     # requires uv and then fails at setting up python envs
     "tests/test_examples.py::test_scripts_can_run[script_path0]"
+    # Requires zarr==2.x to generate zarr stores for the tests
+    "tests/test_regression"
   ];
 
   pythonImportsCheck = [ "zarr" ];
