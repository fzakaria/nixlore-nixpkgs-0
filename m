From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.labgrid: add pytest to dependencies for cross-compilation
Date: Tue, 12 May 2026 21:32:33 +0000
Message-ID: <519550.patch.808e223b1f9e@nixpkgs.nixlore.dev>
In-Reply-To: <519550@nixpkgs.nixlore.dev>
References: <519550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519550/commits/808e223b1f9e0af3c9c9f229ff78e31c8c9bfaa2
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation (e.g. x86_64 → aarch64) was failing because upstream
declares pytest as a mandatory runtime dependency (labgrid is a pytest
plugin via the pytest11 entry point), but nixpkgs only had it in
nativeCheckInputs.

During native builds, nativeCheckInputs are included in nativeBuildInputs
(via doInstallCheck), so pytest is available and the
pythonRuntimeDepsCheckHook passes. However, during cross-compilation,
doInstallCheck is set to false (canExecuteHostOnBuild = false),
nativeCheckInputs are omitted, pytest is unavailable, and the hook fails
with "pytest not installed".

Fix by adding pytest to dependencies, matching the upstream declaration
in pyproject.toml.
---
 pkgs/development/python-modules/labgrid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index e4bb6ac0eef2..b1d36fc2c58f 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -14,6 +14,7 @@
   pexpect,
   psutil,
   pyserial,
+  pytest,
   pytestCheckHook,
   pytest-benchmark,
   pytest-dependency,
@@ -72,6 +73,7 @@ buildPythonPackage rec {
     pyudev
     pyusb
     pyyaml
+    pytest
     requests
     xmodem
   ];
