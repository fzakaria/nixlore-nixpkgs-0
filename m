From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] keeper-commander: init at 18.1.12
Date: Thu, 10 Dec 2026 17:36:09 +0000
Message-ID: <600436.patch.707f1a6394e5@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/707f1a6394e5ec35c5d4749fd15dc7c15dce158b
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Keeper-Security/Commander
---
 pkgs/by-name/ke/keeper-commander/package.nix  | 87 +++++++++++++++++++
 .../keeper-secrets-manager-core/default.nix   |  1 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ke/keeper-commander/package.nix

diff --git a/pkgs/by-name/ke/keeper-commander/package.nix b/pkgs/by-name/ke/keeper-commander/package.nix
new file mode 100644
index 000000000000..e73d0655f63b
--- /dev/null
+++ b/pkgs/by-name/ke/keeper-commander/package.nix
@@ -0,0 +1,87 @@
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
+  # requires protobuf<7,>=6.33.5; nixpkgs provides 7.36.2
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
+  # Required for tests to pass on darwin
+  __darwinAllowLocalNetworking = true;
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
diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
index c538d7d803cd..7cf2d147825d 100644
--- a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
+++ b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  # requires urllib3 >= 2.8.0; nixpkgs provides 2.7.0
   pythonRelaxDeps = [ "urllib3" ];
 
   dependencies = [
