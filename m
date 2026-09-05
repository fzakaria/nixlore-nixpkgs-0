From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-cpuinfo2: init at 10.0.1
Date: Sat, 05 Sep 2026 08:20:50 +0000
Message-ID: <560136.patch.85f8e8e901c4@nixpkgs.nixlore.dev>
In-Reply-To: <560136@nixpkgs.nixlore.dev>
References: <560136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560136/commits/85f8e8e901c4462cd157be84b8b5c90aed05ebd9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for getting CPU info with pure Python

https://github.com/akx/py-cpuinfo2
---
 .../python-modules/py-cpuinfo2/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-cpuinfo2/default.nix

diff --git a/pkgs/development/python-modules/py-cpuinfo2/default.nix b/pkgs/development/python-modules/py-cpuinfo2/default.nix
new file mode 100644
index 000000000000..2a82937c85dc
--- /dev/null
+++ b/pkgs/development/python-modules/py-cpuinfo2/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  nix-update-script,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-cpuinfo2";
+  version = "10.1.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "akx";
+    repo = "py-cpuinfo2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pNesRzR2LynC/if95SZH+47sW6WOJ9soXCyX8TQrpso=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "cpuinfo" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Module for getting CPU info with pure Python";
+    homepage = "https://github.com/akx/py-cpuinfo2";
+    changelog = "https://github.com/akx/py-cpuinfo2/blob/${finalAttrs.src.rev}/ChangeLog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c08adde847c4..e3a8e46651f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14176,6 +14176,8 @@ self: super: with self; {
 
   py-cpuinfo = callPackage ../development/python-modules/py-cpuinfo { };
 
+  py-cpuinfo2 = callPackage ../development/python-modules/py-cpuinfo2 { };
+
   py-dactyl = callPackage ../development/python-modules/py-dactyl { };
 
   py-datastruct = callPackage ../development/python-modules/py-datastruct { };
