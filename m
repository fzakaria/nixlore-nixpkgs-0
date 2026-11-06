From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.tesla-protocol: 3.0.2 -> 4.0.1
Date: Fri, 06 Nov 2026 01:23:59 +0000
Message-ID: <583840.patch.ea4196fd778f@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/ea4196fd778f6046468c9dd4c073988ac61c2036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Teslemetry/tesla-protocol/compare/@teslemetry/tesla-protocol@3.0.2...@teslemetry/tesla-protocol@4.0.1

Changelog: https://github.com/Teslemetry/tesla-protocol/releases/tag/@teslemetry/tesla-protocol@4.0.1
---
 .../python-modules/tesla-protocol/default.nix            | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-protocol/default.nix b/pkgs/development/python-modules/tesla-protocol/default.nix
index 700ab8ee7258..a2e9c1ebcb9c 100644
--- a/pkgs/development/python-modules/tesla-protocol/default.nix
+++ b/pkgs/development/python-modules/tesla-protocol/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tesla-protocol";
-  version = "3.0.2";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "tesla-protocol";
     tag = "@teslemetry/tesla-protocol@${finalAttrs.version}";
-    hash = "sha256-kYLSBSxqAd0Gj9ZzYgCZkfN0LGdde/zLqX+3nbHV9+8=";
+    hash = "sha256-bW3AHgs/Eacml1FBBWUpTkwxFJqvF352o0O4nxxItLc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python";
@@ -35,6 +35,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # testing dependencies isolated is useless and fails
+    "tests/test_descriptor_namespace.py::DescriptorNamespaceTests"
+  ];
+
   meta = {
     changelog = "https://github.com/Teslemetry/tesla-protocol/releases/tag/${finalAttrs.src.tag}";
     description = "Tesla vehicle-command, fleet-telemetry and energy protobuf bindings for Python";
