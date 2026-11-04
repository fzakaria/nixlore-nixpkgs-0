From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.getmac: 0.9.5 -> 0.9.6
Date: Wed, 04 Nov 2026 22:42:14 +0000
Message-ID: <583358.patch.85da725d481a@nixpkgs.nixlore.dev>
In-Reply-To: <583358@nixpkgs.nixlore.dev>
References: <583358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583358/commits/85da725d481a476d38ee846792d7a0a94ebfe94c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GhostofGoes/getmac/compare/0.9.5...0.9.6

Changelog: https://github.com/GhostofGoes/getmac/blob/0.9.6/CHANGELOG.md
---
 pkgs/development/python-modules/getmac/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/getmac/default.nix b/pkgs/development/python-modules/getmac/default.nix
index 3837fa797e2e..565f76663f4f 100644
--- a/pkgs/development/python-modules/getmac/default.nix
+++ b/pkgs/development/python-modules/getmac/default.nix
@@ -11,33 +11,25 @@
 
 buildPythonPackage rec {
   pname = "getmac";
-  version = "0.9.5";
+  version = "0.9.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GhostofGoes";
     repo = "getmac";
     tag = version;
-    hash = "sha256-ZbTCbbASs7+ChmgcDePXSbiHOst6/eCkq9SiKgYhFyM=";
+    hash = "sha256-dyuu2P7I4Ce5KJtreTGWYIv0UnSn9b4Y6JfcsBDeD/0=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    py
     pytest-benchmark
     pytest-mock
     pytestCheckHook
   ];
 
   disabledTests = [
-    # Disable CLI tests
-    "test_cli_main_basic"
-    "test_cli_main_verbose"
-    "test_cli_main_debug"
-    "test_cli_multiple_debug_levels"
-    # Disable test that require network access
-    "test_uuid_lanscan_iface"
     # Mocking issue
     "test_initialize_method_cache_valid_types"
   ];
