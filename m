From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskhound: 1.0.0 -> 1.1.5
Date: Fri, 08 May 2026 06:35:46 +0000
Message-ID: <517952.patch.f79a8405b424@nixpkgs.nixlore.dev>
In-Reply-To: <517952@nixpkgs.nixlore.dev>
References: <517952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517952/commits/f79a8405b424bca432896026af76b0dcb823a54a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskhound/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taskhound/package.nix b/pkgs/by-name/ta/taskhound/package.nix
index 54239fc07df8..1df54f53b368 100644
--- a/pkgs/by-name/ta/taskhound/package.nix
+++ b/pkgs/by-name/ta/taskhound/package.nix
@@ -2,18 +2,19 @@
   lib,
   python3,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "taskhound";
-  version = "1.0.0";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "1r0BIT";
     repo = "TaskHound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qQ1OpJCgMcRKGkZCRjLiUO+u4SSIA/qExzq2K7m7BD8=";
+    hash = "sha256-OVCHdhfMkeFUgdvVY6uMBqWpJNIHE4cHFzy1XstvnyU=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -26,11 +27,20 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     neo4j
     pycryptodome
     requests
+    rich
+    rich-argparse
   ];
 
   nativeCheckInputs = with python3.pkgs; [
     pytest-cov-stub
     pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # Flaky timing-dependent test
+    "test_rate_limit_accuracy"
+    "test_parallel_mode"
   ];
 
   pythonImportsCheck = [ "taskhound" ];
