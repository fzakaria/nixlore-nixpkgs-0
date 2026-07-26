From: "Hobr" <mail@hobr.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.dirhash: init at 0.5.0
Date: Sun, 26 Jul 2026 09:31:29 +0000
Message-ID: <545885.patch.f41bdbfc332c@nixpkgs.nixlore.dev>
In-Reply-To: <545885@nixpkgs.nixlore.dev>
References: <545885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545885/commits/f41bdbfc332c34b7357e35ad954f4fc0c2ae2d06
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.6-sol)
---
 .../python-modules/dirhash/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/dirhash/default.nix

diff --git a/pkgs/development/python-modules/dirhash/default.nix b/pkgs/development/python-modules/dirhash/default.nix
new file mode 100644
index 000000000000..77cce789ae46
--- /dev/null
+++ b/pkgs/development/python-modules/dirhash/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  scantree,
+  setuptools,
+  versioneer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dirhash";
+  version = "0.5.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "andhus";
+    repo = "dirhash-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lTg9GwHArwHnZC7UwQEGa9TVdLKbkVANV84hkKsqQUo=";
+  };
+
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [ scantree ];
+
+  # The CLI is installed in $out/bin rather than next to the Python interpreter.
+  postPatch = ''
+    substituteInPlace tests/test_cli.py \
+      --replace-fail 'os.path.dirname(sys.executable),' "\"$out/bin\","
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "dirhash" ];
+
+  meta = {
+    description = "Python module and CLI for hashing file system directories";
+    homepage = "https://github.com/andhus/dirhash-python";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.hobr ];
+    mainProgram = "dirhash";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a7b453615b4..fd17e8194f2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4380,6 +4380,8 @@ self: super: with self; {
 
   directv = callPackage ../development/python-modules/directv { };
 
+  dirhash = callPackage ../development/python-modules/dirhash { };
+
   dirigera = callPackage ../development/python-modules/dirigera { };
 
   dirsearch = callPackage ../development/python-modules/dirsearch { };
