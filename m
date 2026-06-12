From: "w4tsn" <w4tsn@221b.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iou-cli: init at version 0.3.5
Date: Fri, 12 Jun 2026 20:19:39 +0000
Message-ID: <531140.patch.00b078b6779a@nixpkgs.nixlore.dev>
In-Reply-To: <531140@nixpkgs.nixlore.dev>
References: <531140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531140/commits/00b078b6779a55046365cf2c84b411cdb7475305
X-GitHub-Login: w4tsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iou-cli/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/io/iou-cli/package.nix

diff --git a/pkgs/by-name/io/iou-cli/package.nix b/pkgs/by-name/io/iou-cli/package.nix
new file mode 100644
index 000000000000..36d7606f1941
--- /dev/null
+++ b/pkgs/by-name/io/iou-cli/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitLab,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "iou-cli";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "git.221b.uk";
+    owner = "iou";
+    repo = "cli-client";
+    rev = "24e2ba4a08a89b3101e76258f14334cba52c4493";
+    hash = "sha256-89pRwX3xYI4+FopsJut8+YdX2tbz/dzgX8MMlTtborA=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = with python3Packages; [
+    authlib
+    click
+    cloup
+    questionary
+    requests
+    rich
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ]
+  ++ (with python3Packages; [
+    pytest
+    pytest-cov
+    pytestCheckHook
+    mock
+  ]);
+
+  versionCheckProgramArg = "--version";
+
+  pythonImportsCheck = [
+    "iou_cli"
+  ];
+
+  meta = {
+    description = "Shared expense tracking and splitting. Client application.";
+    homepage = "https://git.221b.uk/iou/cli-client";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      w4tsn
+    ];
+    mainProgram = "iou";
+  };
+}
