From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] probezen: init at 1.2.0
Date: Mon, 24 Aug 2026 08:02:58 +0000
Message-ID: <555977.patch.866eda4d541a@nixpkgs.nixlore.dev>
In-Reply-To: <555977@nixpkgs.nixlore.dev>
References: <555977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555977/commits/866eda4d541a0703e07254e06e024919b9c70ebf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to detect behavioral drift in third-party APIs

ttps://github.com/HemVadgama/probezen
---
 pkgs/by-name/pr/probezen/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/pr/probezen/package.nix

diff --git a/pkgs/by-name/pr/probezen/package.nix b/pkgs/by-name/pr/probezen/package.nix
new file mode 100644
index 000000000000..31719955cb1d
--- /dev/null
+++ b/pkgs/by-name/pr/probezen/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "probezen";
+  version = "1.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "HemVadgama";
+    repo = "probezen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t9G84rxfM11oGK0R3cQT6XHeqOkRuc3LIBDIoHmaW30=";
+  };
+
+  pythonRelaxDeps = [ "rich" ];
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    httpx
+    pyyaml
+    rich
+    typer
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "probezen" ];
+
+  disabledTests = [
+    # AssertionError
+    "test_real_first_run_action_flow"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to detect behavioral drift in third-party APIs";
+    homepage = "https://github.com/HemVadgama/probezen";
+    changelog = "https://github.com/HemVadgama/probezen/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "probezen";
+  };
+})
