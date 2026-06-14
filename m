From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.crytic-compile: enable most tests
Date: Sun, 14 Jun 2026 20:46:36 +0000
Message-ID: <531784.patch.0295bfa20a75@nixpkgs.nixlore.dev>
In-Reply-To: <531784@nixpkgs.nixlore.dev>
References: <531784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531784/commits/0295bfa20a755c32fa501f4281c6881da87adac3
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crytic-compile/default.nix     | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
index 57743194da64..eac0b15de483 100644
--- a/pkgs/development/python-modules/crytic-compile/default.nix
+++ b/pkgs/development/python-modules/crytic-compile/default.nix
@@ -4,9 +4,10 @@
   cbor2,
   fetchFromGitHub,
   pycryptodome,
+  pytestCheckHook,
   uv-build,
   solc-select,
-  toml,
+  solc,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,11 +35,17 @@ buildPythonPackage (finalAttrs: {
     cbor2
     pycryptodome
     solc-select
-    toml
   ];
 
-  # Test require network access
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    solc
+  ];
+
+  disabledTestPaths = [
+    # require network access
+    "tests/test_sourcify_proxy.py"
+  ];
 
   # required for import check to work
   # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
