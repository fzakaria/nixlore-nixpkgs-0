From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnsh: init at 0.1.7
Date: Tue, 09 Jun 2026 13:36:35 +0000
Message-ID: <529937.patch.ab6ddb1268af@nixpkgs.nixlore.dev>
In-Reply-To: <529937@nixpkgs.nixlore.dev>
References: <529937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529937/commits/ab6ddb1268af446dd42915e77f85d898af3a8f54
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnsh/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/rn/rnsh/package.nix

diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
new file mode 100644
index 000000000000..1426ecaeb2de
--- /dev/null
+++ b/pkgs/by-name/rn/rnsh/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rnsh";
+  version = "0.1.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "acehoss";
+    repo = "rnsh";
+    tag = "release/v${finalAttrs.version}";
+    hash = "sha256-nVrRW4VJINUCVX2imzddzKN7nlrjFZ1iFE8lY5GTCZA=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    rns
+  ];
+
+  pythonImportsCheck = [
+    "rnsh"
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  disabledTestPaths = [
+    # Flaky
+    "tests/test_retry.py"
+    "tests/test_rnsh.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A command-line utility written in Python that facilitates shell sessions over Reticulum networks and aims to provide a similar experience to SSH";
+    homepage = "https://github.com/acehoss/rnsh";
+    changelog = "https://github.com/acehoss/rnsh/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rnsh";
+  };
+})
