From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.codeowners: init at 0.8.0
Date: Thu, 22 Jan 2026 12:34:39 +0000
Message-ID: <482664.patch.69093a95ee0e@nixpkgs.nixlore.dev>
In-Reply-To: <482664@nixpkgs.nixlore.dev>
References: <482664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482664/commits/69093a95ee0eec4668572ab5ed4225a7182421ef
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/codeowners/default.nix     | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/codeowners/default.nix

diff --git a/pkgs/development/python-modules/codeowners/default.nix b/pkgs/development/python-modules/codeowners/default.nix
new file mode 100644
index 000000000000..6a753cda536f
--- /dev/null
+++ b/pkgs/development/python-modules/codeowners/default.nix
@@ -0,0 +1,61 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  gitMinimal,
+  lib,
+
+  # build system
+  poetry-core,
+  setuptools,
+
+  # dependencies
+  typing-extensions,
+
+  # test dependencies
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "codeowners";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "codeowners";
+    inherit (finalAttrs) version;
+    hash = "sha256-ZQVydXS2fbSDKj0NXkHA9+uA+IWO4nmW6FseBG+SZvg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry>=0.12" "poetry-core" \
+      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
+  build-system = [
+    poetry-core
+    setuptools
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "codeowners" ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/sbdchd/codeowners/blob/master/CHANGELOG.md";
+    description = "Python library for codeowners files";
+    homepage = "https://github.com/sbdchd/codeowners";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13735ac2daf2..c55f4e68e886 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2896,6 +2896,8 @@ self: super: with self; {
 
   cocotb-bus = callPackage ../development/python-modules/cocotb-bus { };
 
+  codeowners = callPackage ../development/python-modules/codeowners { };
+
   codepy = callPackage ../development/python-modules/codepy { };
 
   coffea = callPackage ../development/python-modules/coffea { };
