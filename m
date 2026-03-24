From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] shed: init at 2025.6.1
Date: Tue, 24 Mar 2026 17:05:55 +0000
Message-ID: <503101.patch.07ec3e10ab62@nixpkgs.nixlore.dev>
In-Reply-To: <503101@nixpkgs.nixlore.dev>
References: <503101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503101/commits/07ec3e10ab62899fa3e4e544b3eff5d27da2bd62
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shed/package.nix | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/sh/shed/package.nix

diff --git a/pkgs/by-name/sh/shed/package.nix b/pkgs/by-name/sh/shed/package.nix
new file mode 100644
index 000000000000..86abc5f6bf77
--- /dev/null
+++ b/pkgs/by-name/sh/shed/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  git,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "shed";
+  version = "2025.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Zac-HD";
+    repo = "shed";
+    tag = finalAttrs.version;
+    hash = "sha256-VF9AsF+hEO4W2lsuZvPQRtJGx2NcRQqjiijSWgQ9kVo=";
+  };
+
+  postUnpack = ''
+    # Tests depend on the source being in a directory named `shed`
+    mv "$sourceRoot" shed
+    sourceRoot=shed
+  '';
+
+  build-system = with python3Packages; [ setuptools ];
+  dependencies = with python3Packages; [
+    black
+    com2ann
+    libcst
+    pyupgrade
+    ruff
+  ];
+
+  nativeCheckInputs =
+    (with python3Packages; [
+      pytestCheckHook
+      pytest-cov
+      flake8-comprehensions
+      hypothesis
+      hypothesmith
+      ruff
+    ])
+    ++ [ git ];
+  preCheck = ''
+    git -c advice.defaultBranchName=false init
+  '';
+  disabledTests = [
+    # Formatting differs with current versions of dependencies.
+    "test_saved_examples[C413-"
+  ];
+  pythonImportsCheck = [ "shed" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Canonicalises Python code";
+    homepage = "https://github.com/Zac-HD/shed";
+    changelog = "https://github.com/Zac-HD/shed/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "shed";
+    maintainers = with lib.maintainers; [ winter ];
+  };
+})
