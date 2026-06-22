From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "python3Packages.python-openstackclient: 9.0.0 -> 10.0.0"
Date: Mon, 22 Jun 2026 06:51:58 +0000
Message-ID: <534161.patch.7bdd387bcfe0@nixpkgs.nixlore.dev>
In-Reply-To: <534161@nixpkgs.nixlore.dev>
References: <534161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534161/commits/7bdd387bcfe08c325eca1263e479ca759bce9bc2
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduced breakage (#532596) and doesn't seem to fulfil the
backport criteria.

cc @SuperSandro2000

This reverts commit 5cb934ec06b7055efc8ded29667380deef7127c4.
Not-cherry-picked-because: reverting an erroneous backport
---
 .../python-openstackclient/default.nix          |  7 ++-----
 .../python-openstackclient/fix-pyproject.patch  | 17 +++++++++++------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index b22d3b4ed7df..a3f49b0f63a3 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   ddt,
-  hacking,
   installShellFiles,
   openstackdocstheme,
   osc-lib,
@@ -36,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-openstackclient";
-  version = "10.0.0";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-openstackclient";
     tag = finalAttrs.version;
-    hash = "sha256-UczEgOtZz4roIFg1R6RDGg0tiiiT6lAgJCdgpmK0960=";
+    hash = "sha256-iqHm3vOENStdGI53Ggln/gWVnF3Lyomel9OFmwz2CJc=";
   };
 
   patches = [
@@ -77,14 +76,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     ddt
-    hacking
     requests-mock
     stestrCheckHook
   ];
 
   disabledTestsRegex = [
     "openstackclient.tests.unit.common.test_module.TestModuleList*"
-    "openstackclient.tests.unit.common.test_clientmanager.TestClientManager*"
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch b/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch
index f04adec52144..4ce54df89254 100644
--- a/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch
+++ b/pkgs/development/python-modules/python-openstackclient/fix-pyproject.patch
@@ -1,13 +1,18 @@
 diff --git a/pyproject.toml b/pyproject.toml
-index 50d90b4c..b256bb2a 100644
+index 37fb8d0c..21571714 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -776,7 +776,7 @@ volume_summary = "openstackclient.volume.v3.volume:VolumeSummary"
+@@ -730,10 +730,9 @@ volume_transfer_request_show = "openstackclient.volume.v3.volume_transfer_reques
+ volume_summary = "openstackclient.volume.v3.volume:VolumeSummary"
  volume_revert = "openstackclient.volume.v3.volume:VolumeRevertToSnapshot"
  
- [tool.setuptools.packages.find]
--include = ["openstackclient"]
-+include = ["openstackclient", "openstackclient.*"]
+-[tool.setuptools]
+-packages = [
+-    "openstackclient"
+-]
++[tool.setuptools.packages.find]
++where = ["."]
++include = ["openstackclient*"]
  
  [tool.mypy]
- python_version = "3.11"
\ No newline at end of file
+ python_version = "3.10"
