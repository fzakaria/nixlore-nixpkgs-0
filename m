From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/87] python3Packages.py-nanotts: init at 0.1.2
Date: Tue, 01 Dec 2026 15:28:25 +0000
Message-ID: <596149.patch.9f1688c39c58@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/9f1688c39c5843f7480dce482d84cb0176403bd5
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-nanotts/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-nanotts/default.nix

diff --git a/pkgs/development/python-modules/py-nanotts/default.nix b/pkgs/development/python-modules/py-nanotts/default.nix
new file mode 100644
index 000000000000..d98a3501d39a
--- /dev/null
+++ b/pkgs/development/python-modules/py-nanotts/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-nanotts";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rhasspy";
+    repo = "py-nanotts";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u/CSTo8KzECQTnmHHnNrBCdiL+MEfKczAObwAAvO9zA=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = "cd tests";
+
+  pythonImportsCheck = [ "py_nanotts" ];
+
+  meta = {
+    description = "Python bindings for NanoTTS (PicoTTS)";
+    homepage = "https://github.com/rhasspy/py-nanotts";
+    changelog = "https://github.com/rhasspy/py-nanotts/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..ec7fb7b2e6d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14609,6 +14609,8 @@ self: super: with self; {
 
   py-multihash = callPackage ../development/python-modules/py-multihash { };
 
+  py-nanotts = callPackage ../development/python-modules/py-nanotts { };
+
   py-netgear-plus = callPackage ../development/python-modules/py-netgear-plus { };
 
   py-nextbusnext = callPackage ../development/python-modules/py-nextbusnext { };
