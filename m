From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.environ-config: init at 24.1.0
Date: Thu, 14 Aug 2025 14:16:59 +0000
Message-ID: <433686.patch.60bfdc0572e2@nixpkgs.nixlore.dev>
In-Reply-To: <433686@nixpkgs.nixlore.dev>
References: <433686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433686/commits/60bfdc0572e2f35e706027b390b44739b7fa78a1
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/environ-config/default.nix | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/environ-config/default.nix

diff --git a/pkgs/development/python-modules/environ-config/default.nix b/pkgs/development/python-modules/environ-config/default.nix
new file mode 100644
index 000000000000..06e82efea86c
--- /dev/null
+++ b/pkgs/development/python-modules/environ-config/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  hatch-fancy-pypi-readme,
+  attrs,
+  importlib-metadata,
+  pytestCheckHook,
+  moto,
+}:
+buildPythonPackage rec {
+  pname = "environ-config";
+  version = "24.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    repo = "environ-config";
+    owner = "hynek";
+    tag = version;
+    hash = "sha256-XiJNLQgKhf9hXQfIMsfiEaHx7IHaExhphpYfOBgIT+s=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+    hatch-fancy-pypi-readme
+  ];
+
+  dependencies = [
+    attrs
+    importlib-metadata
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    moto
+  ];
+
+  pythonImportsCheck = [ "environ" ];
+
+  meta = {
+    description = "Python Application Configuration With Environment Variables";
+    homepage = "https://github.com/hynek/environ-config";
+    changelog = "https://github.com/hynek/environ-config/releases/tag/${version}";
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [ lykos153 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f07217d973d..cac1f55f9e80 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4683,6 +4683,8 @@ self: super: with self; {
 
   env-canada = callPackage ../development/python-modules/env-canada { };
 
+  environ-config = callPackage ../development/python-modules/environ-config { };
+
   environmental-override = callPackage ../development/python-modules/environmental-override { };
 
   environs = callPackage ../development/python-modules/environs { };
