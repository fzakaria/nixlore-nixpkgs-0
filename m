From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/87] python3Packages.pydeako-community: init at 0.7.1
Date: Tue, 01 Dec 2026 15:28:23 +0000
Message-ID: <596149.patch.cc5428119614@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/cc5428119614ea0b3a181782802d73078a04cca7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pydeako-community/default.nix             | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydeako-community/default.nix

diff --git a/pkgs/development/python-modules/pydeako-community/default.nix b/pkgs/development/python-modules/pydeako-community/default.nix
new file mode 100644
index 000000000000..f76286345e06
--- /dev/null
+++ b/pkgs/development/python-modules/pydeako-community/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hypothesis,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+  zeroconf,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydeako-community";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydeako-community";
+    repo = "pydeako";
+    tag = finalAttrs.version;
+    hash = "sha256-BXB66Pt5rL0Xa9tZRsIqDTkQxmaN04iytF0jlwgzHIM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==84.2.1" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ zeroconf ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "pydeako" ];
+
+  meta = {
+    description = "Discover and control Deako smart switches on the local network";
+    homepage = "https://github.com/pydeako-community/pydeako";
+    changelog = "https://github.com/pydeako-community/pydeako/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..2ad9db956cf4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15070,6 +15070,8 @@ self: super: with self; {
 
   pydeako = callPackage ../development/python-modules/pydeako { };
 
+  pydeako-community = callPackage ../development/python-modules/pydeako-community { };
+
   pydeck = callPackage ../development/python-modules/pydeck { };
 
   pydeconz = callPackage ../development/python-modules/pydeconz { };
