From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] python3Packages.blocksat-cli: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:42 +0000
Message-ID: <482889.patch.e78892fa0785@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/e78892fa07858ddcb05886e1075f80ffda218921
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blocksat-cli/package.nix      |  5 ++
 pkgs/by-name/bl/blocksat-cli/unwrapped.nix    | 74 +++++++++++++++++++
 .../python-modules/blocksat-cli/default.nix   | 74 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 80 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/bl/blocksat-cli/package.nix
 create mode 100644 pkgs/by-name/bl/blocksat-cli/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/blocksat-cli/default.nix

diff --git a/pkgs/by-name/bl/blocksat-cli/package.nix b/pkgs/by-name/bl/blocksat-cli/package.nix
new file mode 100644
index 000000000000..ffb132806d9b
--- /dev/null
+++ b/pkgs/by-name/bl/blocksat-cli/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.blocksat-cli
diff --git a/pkgs/by-name/bl/blocksat-cli/unwrapped.nix b/pkgs/by-name/bl/blocksat-cli/unwrapped.nix
new file mode 100644
index 000000000000..0131150c4e0a
--- /dev/null
+++ b/pkgs/by-name/bl/blocksat-cli/unwrapped.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  distro,
+  fetchFromGitHub,
+  pyasyncore,
+  pysnmp,
+  pysnmplib,
+  pytestCheckHook,
+  python-gnupg,
+  pythonAtLeast,
+  qrcode,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "blocksat-cli";
+  version = "2.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Blockstream";
+    repo = "satellite";
+    tag = "v${version}";
+    hash = "sha256-SH1MZx/ZkhhWhxhREqFCGoob58J2XMZSpe+q7UgiyF4=";
+  };
+
+  # Upstream setup.py installs both the CLI and GUI versions.
+  # To pull only the required dependencyes, either setup_cli.py or setup_gui.py should be used.
+  postPatch = ''
+    mv setup_cli.py setup.py
+  '';
+
+  pythonRelaxDeps = [ "pyasyncore" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    distro
+    pysnmp
+    pysnmplib
+    python-gnupg
+    qrcode
+    requests
+  ]
+  ++ lib.optionals (pythonAtLeast "3.12") [ pyasyncore ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    "test_monitor_get_stats"
+    "test_monitor_update_with_reporting_enabled"
+    "test_erasure_recovery"
+    # Non-NixOS package managers are not present in the build environment.
+    "test_parse_upgradable_list_apt"
+    "test_parse_upgradable_list_dnf"
+    # Fails due to GPG clearsign output lacking trailing newline in some setups.
+    "test_clearsign_verification"
+  ];
+
+  disabledTestPaths = [ "blocksatgui/tests/" ];
+
+  pythonImportsCheck = [ "blocksatcli" ];
+
+  meta = {
+    description = "Blockstream Satellite CLI";
+    homepage = "https://github.com/Blockstream/satellite";
+    changelog = "https://github.com/Blockstream/satellite/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ prusnak ];
+    mainProgram = "blocksat-cli";
+  };
+}
diff --git a/pkgs/development/python-modules/blocksat-cli/default.nix b/pkgs/development/python-modules/blocksat-cli/default.nix
deleted file mode 100644
index 0131150c4e0a..000000000000
--- a/pkgs/development/python-modules/blocksat-cli/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  distro,
-  fetchFromGitHub,
-  pyasyncore,
-  pysnmp,
-  pysnmplib,
-  pytestCheckHook,
-  python-gnupg,
-  pythonAtLeast,
-  qrcode,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "blocksat-cli";
-  version = "2.5.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Blockstream";
-    repo = "satellite";
-    tag = "v${version}";
-    hash = "sha256-SH1MZx/ZkhhWhxhREqFCGoob58J2XMZSpe+q7UgiyF4=";
-  };
-
-  # Upstream setup.py installs both the CLI and GUI versions.
-  # To pull only the required dependencyes, either setup_cli.py or setup_gui.py should be used.
-  postPatch = ''
-    mv setup_cli.py setup.py
-  '';
-
-  pythonRelaxDeps = [ "pyasyncore" ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    distro
-    pysnmp
-    pysnmplib
-    python-gnupg
-    qrcode
-    requests
-  ]
-  ++ lib.optionals (pythonAtLeast "3.12") [ pyasyncore ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    "test_monitor_get_stats"
-    "test_monitor_update_with_reporting_enabled"
-    "test_erasure_recovery"
-    # Non-NixOS package managers are not present in the build environment.
-    "test_parse_upgradable_list_apt"
-    "test_parse_upgradable_list_dnf"
-    # Fails due to GPG clearsign output lacking trailing newline in some setups.
-    "test_clearsign_verification"
-  ];
-
-  disabledTestPaths = [ "blocksatgui/tests/" ];
-
-  pythonImportsCheck = [ "blocksatcli" ];
-
-  meta = {
-    description = "Blockstream Satellite CLI";
-    homepage = "https://github.com/Blockstream/satellite";
-    changelog = "https://github.com/Blockstream/satellite/releases/tag/${src.tag}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ prusnak ];
-    mainProgram = "blocksat-cli";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 371c8b18ba2e..f434b918426e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1409,8 +1409,6 @@ with pkgs;
 
   bitwarden-menu = python3Packages.callPackage ../applications/misc/bitwarden-menu { };
 
-  blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
-
   bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
   bucklespring = bucklespring-x11;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff5132351e68..09d9b7b9c65c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2156,7 +2156,7 @@ self: super: with self; {
 
   blockfrost-python = callPackage ../development/python-modules/blockfrost-python { };
 
-  blocksat-cli = callPackage ../development/python-modules/blocksat-cli { };
+  blocksat-cli = callPackage ../by-name/bl/blocksat-cli/unwrapped.nix { };
 
   bloodhound-py = callPackage ../by-name/bl/bloodhound-py/unwrapped.nix { };
 
