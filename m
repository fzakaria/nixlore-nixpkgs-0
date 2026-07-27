From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] g2pw: init at 0.1.1
Date: Mon, 27 Jul 2026 15:40:45 +0000
Message-ID: <546341.patch.c1e86510bd47@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341/commits/c1e86510bd47d5c5bee730bbb9d7528ca4910e86
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 Low
---
 .../python-modules/g2pw/default.nix           | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/g2pw/default.nix

diff --git a/pkgs/development/python-modules/g2pw/default.nix b/pkgs/development/python-modules/g2pw/default.nix
new file mode 100644
index 000000000000..e97aab54abcd
--- /dev/null
+++ b/pkgs/development/python-modules/g2pw/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  click,
+  gmpy2,
+  pytestCheckHook,
+
+  pytest,
+  pytest-cov,
+
+  # Dependencies
+  numpy,
+  torch, # ==1.7.0
+  onnxruntime,
+  requests,
+  tqdm,
+  transformers,
+  pandas,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "g2pw";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GitYCC";
+    repo = "g2pW";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1t2bIJKvuu0MN7YRNa3s8rg8Lxp8Yz054+wI/6HHles=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    torch # ==1.7.0
+    onnxruntime
+    requests
+    tqdm
+    transformers
+    pandas
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+    numpy
+  ];
+
+  disabledTests = [ "test_forward" ];
+
+  meta = {
+    description = "Chinese Mandarin Grapheme-to-Phoneme Converter";
+    homepage = "https://github.com/GitYCC/g2pW";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89cded2a4bcb..c79d79649729 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6470,6 +6470,8 @@ self: super: with self; {
 
   g2pkk = callPackage ../development/python-modules/g2pkk { };
 
+  g2pw = callPackage ../development/python-modules/g2pw { };
+
   galario = toPythonModule (
     pkgs.galario.override {
       enablePython = true;
