From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.iamdata: init at 0.1.202509241
Date: Wed, 24 Sep 2025 18:43:21 +0000
Message-ID: <445863.patch.3e5cde76e5e4@nixpkgs.nixlore.dev>
In-Reply-To: <445863@nixpkgs.nixlore.dev>
References: <445863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445863/commits/3e5cde76e5e4f9763d400a1d01f09cc070920856
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for utilizing AWS IAM data for Services, Actions, Resources,
and Condition Keys

https://github.com/cloud-copilot/iam-data-python
---
 .../python-modules/iamdata/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/iamdata/default.nix

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
new file mode 100644
index 000000000000..00ee59189ce9
--- /dev/null
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "iamdata";
+  version = "0.1.202509241";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cloud-copilot";
+    repo = "iam-data-python";
+    tag = "v${version}";
+    hash = "sha256-bZkU+9wrFqokw8/6FzjoCu2vNUWcJRNj8f6b+XCFKlc=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "iamdata" ];
+
+  enabledTestPaths = [ "iamdata/tests/*.py" ];
+
+  meta = {
+    description = "Module for utilizing AWS IAM data for Services, Actions, Resources, and Condition Keys";
+    homepage = "https://github.com/cloud-copilot/iam-data-python";
+    changelog = "https://github.com/cloud-copilot/iam-data-python/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eac9919589a9..dd68f0bbe029 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6894,6 +6894,8 @@ self: super: with self; {
 
   i3ipc = callPackage ../development/python-modules/i3ipc { };
 
+  iamdata = callPackage ../development/python-modules/iamdata { };
+
   iammeter = callPackage ../development/python-modules/iammeter { };
 
   iapws = callPackage ../development/python-modules/iapws { };
