From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yb: init at 0.1.0
Date: Sun, 23 Nov 2025 16:11:21 +0000
Message-ID: <464310.patch.b5a14a5c660a@nixpkgs.nixlore.dev>
In-Reply-To: <464310@nixpkgs.nixlore.dev>
References: <464310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464310/commits/b5a14a5c660adedc18da9744db7d8c0b1b401417
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yb/yb/package.nix | 97 ++++++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/yb/yb/package.nix

diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
new file mode 100644
index 000000000000..0a51e60224cc
--- /dev/null
+++ b/pkgs/by-name/yb/yb/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  opensc,
+  openssl,
+  yubico-piv-tool,
+  yubikey-manager,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "yb";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "douzebis";
+    repo = "yb";
+    rev = "v${version}";
+    hash = "sha256-Eq3qFDzi/G4qQ3UUZWyl42zMYAO2C0ipV2yXxt2EAUw=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    cryptography
+    prompt-toolkit
+    pyscard
+    pyyaml
+    yubikey-manager
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  buildInputs = [
+    opensc
+    openssl
+    yubico-piv-tool
+    yubikey-manager
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [
+      opensc
+      openssl
+      yubico-piv-tool
+      yubikey-manager
+    ]}"
+    "--set"
+    "LD_LIBRARY_PATH"
+    "${yubico-piv-tool}/lib"
+  ];
+
+  pythonImportsCheck = [
+    "yb"
+  ];
+
+  # Run subset of tests that don't require YubiKey hardware
+  doCheck = true;
+  pytestFlagsArray = [
+    "tests"
+  ];
+
+  meta = {
+    description = "CLI tool for securely storing and retrieving binary blobs using YubiKey";
+    longDescription = ''
+      yb is a command-line tool that provides secure blob storage using a YubiKey device.
+      It leverages the YubiKey's PIV (Personal Identity Verification) application to store
+      encrypted or unencrypted binary data in custom PIV data objects. The tool uses hybrid
+      encryption (ECDH + AES-256-CBC) to protect sensitive data with hardware-backed
+      cryptographic keys.
+
+      Features:
+      - Hardware-backed encryption using YubiKey PIV
+      - ~36 KB storage capacity (expandable to ~48 KB)
+      - PIN-protected management key mode
+      - Multi-device support with interactive selection
+      - Shell auto-completion for blob names
+      - Glob pattern filtering
+    '';
+    homepage = "https://github.com/douzebis/yb";
+    changelog = "https://github.com/douzebis/yb/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+    mainProgram = "yb";
+    platforms = lib.platforms.linux;
+  };
+}
