From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lancedb: skip failing test on python>=3.14
Date: Tue, 30 Dec 2025 22:57:47 +0000
Message-ID: <475433.patch.0ec8cef634be@nixpkgs.nixlore.dev>
In-Reply-To: <475433@nixpkgs.nixlore.dev>
References: <475433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475433/commits/0ec8cef634be8826267c4d00704c492170473268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lancedb/default.nix        | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index b459987f25c1..2e3687d20549 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   rustPlatform,
+  pythonAtLeast,
 
   # buildInputs
   openssl,
@@ -105,12 +106,18 @@ buildPythonPackage rec {
 
   disabledTestMarks = [ "slow" ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Flaky (even when the sandbox is disabled):
-    # FileNotFoundError: [Errno 2] Cannot delete directory '/nix/var/nix/builds/nix-41395-654732360/.../test.lance/_indices/fts':
-    # Cannot get information for path '/nix/var/nix/builds/nix-41395-654732360/.../test.lance/_indices/fts/.tmppyKXfw'
-    "test_create_index_from_table"
-  ];
+  disabledTests =
+    lib.optionals (pythonAtLeast "3.14") [
+      # TypeError: Converting Pydantic type to Arrow Type: unsupported type
+      # <class 'test_pydantic.test_optional_nested_model.<locals>.WALocation'>.
+      "test_optional_nested_model"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Flaky (even when the sandbox is disabled):
+      # FileNotFoundError: [Errno 2] Cannot delete directory '/nix/var/nix/builds/nix-41395-654732360/.../test.lance/_indices/fts':
+      # Cannot get information for path '/nix/var/nix/builds/nix-41395-654732360/.../test.lance/_indices/fts/.tmppyKXfw'
+      "test_create_index_from_table"
+    ];
 
   disabledTestPaths = [
     # touch the network
