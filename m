From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eumdac: init at 3.1.1
Date: Fri, 27 Feb 2026 12:14:29 +0000
Message-ID: <494792.patch.350041ca744e@nixpkgs.nixlore.dev>
In-Reply-To: <494792@nixpkgs.nixlore.dev>
References: <494792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494792/commits/350041ca744e48be63d373b00f76e56bc69d7651
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eumdac/default.nix         | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/eumdac/default.nix

diff --git a/pkgs/development/python-modules/eumdac/default.nix b/pkgs/development/python-modules/eumdac/default.nix
new file mode 100644
index 000000000000..282ad6be16a9
--- /dev/null
+++ b/pkgs/development/python-modules/eumdac/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  fetchFromGitLab,
+  nix-update-script,
+  paho-mqtt,
+  pytestCheckHook,
+  pyyaml,
+  requests,
+  responses,
+  setuptools,
+  urllib3,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "eumdac";
+  version = "3.1.1";
+  pyproject = true;
+
+  # PyPI sdist omits tests/base.py and tests/data fixtures.
+  src = fetchFromGitLab {
+    domain = "gitlab.eumetsat.int";
+    group = "eumetlab";
+    owner = "data-services";
+    repo = pname;
+    tag = version;
+    hash = "sha256-756KYhlmQR/s7uRO5+m3XPIDbd8pEW3mE2szhYz/MxY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    certifi
+    paho-mqtt
+    pyyaml
+    requests
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    export EUMDAC_CONFIG_DIR="$TMPDIR/.eumdac"
+    mkdir -p "$EUMDAC_CONFIG_DIR/orders/active"
+
+    # `from sh import eumdac` is an unused import that fails collection in nix.
+    substituteInPlace tests/test_subscription.py \
+      --replace-fail "from sh import eumdac" ""
+  '';
+
+  disabledTestPaths = [
+    # Requires live EUMETSAT endpoints.
+    "tests/test_other_functional.py"
+  ];
+
+  pythonImportsCheck = [ "eumdac" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "EUMETSAT Data Access Client";
+    homepage = "https://gitlab.eumetsat.int/eumetlab/data-services/eumdac";
+    changelog = "https://user.eumetsat.int/resources/user-guides/eumetsat-data-access-client-eumdac-release-changelog";
+    license = lib.licenses.mit;
+    mainProgram = "eumdac";
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e707fbef7e0e..c82b57b09a5b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5110,6 +5110,8 @@ self: super: with self; {
 
   eufylife-ble-client = callPackage ../development/python-modules/eufylife-ble-client { };
 
+  eumdac = callPackage ../development/python-modules/eumdac { };
+
   euporie = callPackage ../development/python-modules/euporie { };
 
   eval-type-backport = callPackage ../development/python-modules/eval-type-backport { };
