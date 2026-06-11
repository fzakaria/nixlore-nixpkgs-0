From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] semble: init at 0.3.3
Date: Thu, 11 Jun 2026 19:32:26 +0000
Message-ID: <530834.patch.c402ebc0ea09@nixpkgs.nixlore.dev>
In-Reply-To: <530834@nixpkgs.nixlore.dev>
References: <530834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530834/commits/c402ebc0ea091e131f16e0434369920c0e544fb0
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast and accurate code search for agents.

Assisted-by: Z.Ai/GLM
---
 pkgs/by-name/se/semble/package.nix | 77 ++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/se/semble/package.nix

diff --git a/pkgs/by-name/se/semble/package.nix b/pkgs/by-name/se/semble/package.nix
new file mode 100644
index 000000000000..00c8124b5b9f
--- /dev/null
+++ b/pkgs/by-name/se/semble/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitHub,
+  git,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "semble";
+  version = "0.3.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MinishLab";
+    repo = "semble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AZJYGrYrvAa+qm95lU8Dz1Gq+bHUgrGay8chgZzhs68=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  dependencies =
+    with python3Packages;
+    [
+      bm25s
+      model2vec
+      numpy
+      orjson
+      pathspec
+      questionary
+      tree-sitter
+      tree-sitter-language-pack
+      vicinity
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.mcp;
+
+  passthru.optional-dependencies = with python3Packages; {
+    mcp = [
+      mcp
+      watchfiles
+    ];
+  };
+
+  nativeCheckInputs = [
+    git
+  ]
+  ++ (with python3Packages; [
+    pytestCheckHook
+    pytest-cov
+  ]);
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  disabledTestPaths = [
+    # Downloads a tree-sitter JSON5 grammar at runtime (requires network)
+    "tests/test_installer.py"
+  ];
+
+  pythonImportsCheck = [ "semble" ];
+
+  meta = {
+    description = "Fast and accurate code search for agents";
+    homepage = "https://github.com/MinishLab/semble";
+    changelog = "https://github.com/MinishLab/semble/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gdifolco ];
+    mainProgram = "semble";
+  };
+})
