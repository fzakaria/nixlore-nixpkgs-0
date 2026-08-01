From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bambi: 0.18.0 -> 0.19.0
Date: Sat, 01 Aug 2026 00:08:12 +0000
Message-ID: <547937.patch.05dfd7c6ef35@nixpkgs.nixlore.dev>
In-Reply-To: <547937@nixpkgs.nixlore.dev>
References: <547937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547937/commits/05dfd7c6ef352ab4744d6ea24ac50b20b21caa8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bambinos/bambi/compare/0.18.0...0.19.0

Changelog: https://github.com/bambinos/bambi/releases/tag/0.19.0
---
 pkgs/development/python-modules/bambi/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 370c916452dd..d46086b896c6 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -28,14 +28,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bambi";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bambinos";
     repo = "bambi";
     tag = finalAttrs.version;
-    hash = "sha256-vxsjPYQkqvmB5oKKl29+xq1BPEzBTozz9/W5mICWI4A=";
+    hash = "sha256-2BLbvdVN+wkmP2NCGaBoJO10hbBXUJ1/Q7bjRN4idWM=";
   };
 
   build-system = [
@@ -74,6 +75,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # Requires `nutpie`, which is not packaged in nixpkgs
+    "test_nuts_parameter_forwarded_to_external_samplers"
+
     # ValueError: dtype attribute is not a valid dtype instance
     "test_vonmises_regression"
 
@@ -89,6 +93,8 @@ buildPythonPackage (finalAttrs: {
 
     # Tests require network access
     "test_alias_equal_to_name"
+    "test_exclusion"
+    "test_inplace_false"
     "test_average_by"
     "test_ax"
     "test_basic"
