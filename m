From: "Xaver Wenhart" <git@xavwe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.repro-zipfile: init at 0.4.1
Date: Thu, 23 Jul 2026 16:13:54 +0000
Message-ID: <544912.patch.f4a9749b636e@nixpkgs.nixlore.dev>
In-Reply-To: <544912@nixpkgs.nixlore.dev>
References: <544912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544912/commits/f4a9749b636ed0799580f96814d6ad2d6b56e6e0
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/repro-zipfile/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/repro-zipfile/default.nix

diff --git a/pkgs/development/python-modules/repro-zipfile/default.nix b/pkgs/development/python-modules/repro-zipfile/default.nix
new file mode 100644
index 000000000000..bb637a0231f7
--- /dev/null
+++ b/pkgs/development/python-modules/repro-zipfile/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pytest-cases,
+  pytest-cov,
+  zip,
+}:
+
+buildPythonPackage rec {
+  pname = "repro-zipfile";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "drivendataorg";
+    repo = "repro-zipfile";
+    rev = "v${version}";
+    hash = "sha256-UpxgxD6KhtMlo7iKjcciQouiJumC4ogqUflibJFvRsQ=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [
+    "repro_zipfile"
+  ];
+
+  disabledTestPaths = [
+    "tests/test_cli.py" # those tests depend on the cli "rpzip" which depends on repro-zipfile (circular dependencies)
+  ];
+
+  # without that the "test_writestr" test with python 3.14 fails
+  preCheck = ''
+    unset SOURCE_DATE_EPOCH
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cases
+    pytest-cov
+  ];
+
+  meta = {
+    description = "A tiny, zero-dependency replacement for Python's zipfile.ZipFile for creating reproducible/deterministic ZIP archives";
+    homepage = "https://github.com/drivendataorg/repro-zipfile";
+    changelog = "https://github.com/drivendataorg/repro-zipfile/blob/${src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      psfl
+    ];
+    maintainers = with lib.maintainers; [ xavwe ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59611c41a313..8c888fea8704 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17589,6 +17589,8 @@ self: super: with self; {
 
   reprint = callPackage ../development/python-modules/reprint { };
 
+  repro-zipfile = callPackage ../development/python-modules/repro-zipfile { };
+
   reproject = callPackage ../development/python-modules/reproject { };
 
   reprshed = callPackage ../development/python-modules/reprshed { };
