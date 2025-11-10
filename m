From: "gesperon" <gesperon@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] keeper-security-commander: init at 17.1.14
Date: Mon, 10 Nov 2025 16:17:55 +0000
Message-ID: <460391.patch.fb95638b5fc1@nixpkgs.nixlore.dev>
In-Reply-To: <460391@nixpkgs.nixlore.dev>
References: <460391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460391/commits/fb95638b5fc1338382c7a508490f13e7eafa9f4b
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ke/keeper-security-commander/package.nix  | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ke/keeper-security-commander/package.nix

diff --git a/pkgs/by-name/ke/keeper-security-commander/package.nix b/pkgs/by-name/ke/keeper-security-commander/package.nix
new file mode 100644
index 000000000000..cfef5ad90a26
--- /dev/null
+++ b/pkgs/by-name/ke/keeper-security-commander/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  name = "keeper-security-commander";
+  pname = "commander";
+  version = "17.1.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Keeper-Security";
+    repo = "Commander";
+    rev = "v${version}";
+    hash = "sha256-NIPKwWvUBkaM8eMW7J56viZoYSHRkxB0WF3DlCS7TAA=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    asciitree
+    bcrypt
+    colorama
+    cryptography
+    fido2
+    flask
+    flask-limiter
+    fpdf2
+    keeper-pam-webrtc-rs
+    keeper-secrets-manager-core
+    prompt-toolkit
+    protobuf
+    psutil
+    pycryptodomex
+    pydantic
+    pyngrok
+    pyperclip
+    python-dotenv
+    requests
+    tabulate
+    websockets
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestPaths = [
+    "tests/test_enterprise_commands.py" # No such file or directory: '/build/source/tests/enterprise.json'
+    "tests/test_vault_commands.py" # No such file or directory: '/build/source/tests/vault.json'
+  ];
+  doCheck = true;
+
+  meta = {
+    description = "Keeper Commander is a python-based CLI and SDK interface to the Keeper Security platform. Provides administrative controls, reporting, import/export and vault management.";
+    homepage = "https://github.com/Keeper-Security/Commander";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gesperon ];
+    mainProgram = "keeper";
+  };
+}
