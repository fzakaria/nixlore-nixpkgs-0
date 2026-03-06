From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obliteratus: init at 0.1.2-unstable-2026-03-05
Date: Fri, 06 Mar 2026 15:22:15 +0000
Message-ID: <497249.patch.56f11a0d7328@nixpkgs.nixlore.dev>
In-Reply-To: <497249@nixpkgs.nixlore.dev>
References: <497249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497249/commits/56f11a0d7328ec41dd1899aea6f4cbdbeadcc835
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ablation Suite for HuggingFace transformers

https://github.com/elder-plinius/OBLITERATUS
---
 pkgs/by-name/ob/obliteratus/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ob/obliteratus/package.nix

diff --git a/pkgs/by-name/ob/obliteratus/package.nix b/pkgs/by-name/ob/obliteratus/package.nix
new file mode 100644
index 000000000000..71e950eb9c22
--- /dev/null
+++ b/pkgs/by-name/ob/obliteratus/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "obliteratus";
+  version = "0.1.2-unstable-2026-03-05";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "elder-plinius";
+    repo = "OBLITERATUS";
+    rev = "984ce140592a9385347934f9ca647413ba9fac76";
+    hash = "sha256-U5DcRC1/IEQRlBGLIfsCX48ZCxPkpzEhg8qIw3ytJps=";
+  };
+
+  __structuredAttrs = true;
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    accelerate
+    bitsandbytes
+    datasets
+    matplotlib
+    numpy
+    pandas
+    pyyaml
+    rich
+    safetensors
+    scikit-learn
+    seaborn
+    torch
+    tqdm
+    transformers
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    spaces = [ gradio ];
+  };
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+  # This increases the build time significantly
+  # ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "obliteratus" ];
+
+  meta = {
+    description = "Ablation Suite for HuggingFace transformers";
+    homepage = "https://github.com/elder-plinius/OBLITERATUS";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "obliteratus";
+  };
+})
