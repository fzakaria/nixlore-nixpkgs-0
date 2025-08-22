From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.shelljob: init at 0.6.3
Date: Fri, 22 Aug 2025 17:25:12 +0000
Message-ID: <435936.patch.3e37c799a74f@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936/commits/3e37c799a74fbc8ae47477b3b4b559f9680dc4b7
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shelljob/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/shelljob/default.nix

diff --git a/pkgs/development/python-modules/shelljob/default.nix b/pkgs/development/python-modules/shelljob/default.nix
new file mode 100644
index 000000000000..557f8d0f7a8d
--- /dev/null
+++ b/pkgs/development/python-modules/shelljob/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "shelljob";
+  version = "0.6.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mortoray";
+    repo = "shelljob";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UJ8DcQaYUiZMZ4hh2juQ/HUwY4LtH6GDjZWioNnfBmw=";
+  };
+
+  # setup.py version value in tag is invalid, see https://github.com/mortoray/shelljob/blob/v0.6.3/setup.py#L20
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '0.6.2' '${finalAttrs.version}'
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "shelljob" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # requires external resources (hello.txt, internet access via curl, fhs)
+  disabledTests = [
+    "test_basic"
+    "test_unicode_group"
+    "test_example"
+    "test_encoding"
+  ];
+
+  meta = {
+    description = "Python process and file system module";
+    homepage = "https://github.com/mortoray/shelljob";
+    changelog = "https://github.com/mortoray/shelljob/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f66d6ca1968e..cbb277e1564f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18840,6 +18840,8 @@ self: super: with self; {
 
   shellingham = callPackage ../development/python-modules/shellingham { };
 
+  shelljob = callPackage ../development/python-modules/shelljob { };
+
   sherpa-onnx = callPackage ../development/python-modules/sherpa-onnx {
     sherpa-onnx = pkgs.sherpa-onnx.override {
       python3Packages = self;
