From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] keeper-commander: init at 18.1.12
Date: Tue, 08 Dec 2026 13:51:43 +0000
Message-ID: <599253.patch.c69593776b34@nixpkgs.nixlore.dev>
In-Reply-To: <599253@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253/commits/c69593776b34e4448c233e0eedc28aa1f1cc948a
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Keeper-Security/Commander
---
 pkgs/by-name/ke/keeper-commander/package.nix | 84 ++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ke/keeper-commander/package.nix

diff --git a/pkgs/by-name/ke/keeper-commander/package.nix b/pkgs/by-name/ke/keeper-commander/package.nix
new file mode 100644
index 000000000000..bf2340800eb6
--- /dev/null
+++ b/pkgs/by-name/ke/keeper-commander/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "keeper-commander";
+  version = "18.1.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Keeper-Security";
+    repo = "Commander";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fZhPQirk8OvbIoeg9GNGs4dzm0esNEVkL8G/Q2bpFQY=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [ "protobuf" ];
+
+  dependencies =
+    with python3Packages;
+    [
+      asciitree
+      bcrypt
+      zxcvbn
+      colorama
+      cryptography
+      fido2
+      flask
+      flask-limiter
+      keeper-secrets-manager-core
+      prompt-toolkit
+      protobuf
+      googleapis-common-protos
+      psutil
+      pycryptodomex
+      pyngrok
+      pyperclip
+      python-dotenv
+      keyring
+      platformdirs
+      requests
+      tabulate
+      websockets
+      keeper-pam-webrtc-rs
+      pydantic
+      fpdf2
+      tzlocal
+      keeper-mlkem
+      textual
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cbor2
+      pyobjc-framework-LocalAuthentication
+    ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  # tests/ holds integration tests that need a live Keeper account
+  enabledTestPaths = [ "unit-tests" ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  meta = {
+    description = "Python-based CLI and SDK interface to the Keeper Security platform";
+    homepage = "https://www.keepersecurity.com/features/cli-vault-access/";
+    changelog = "https://github.com/Keeper-Security/Commander/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      delafthi
+    ];
+    mainProgram = "keeper";
+  };
+})
