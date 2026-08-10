From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.harbor-python: init at 1.5.0
Date: Mon, 10 Aug 2026 22:16:49 +0000
Message-ID: <551294.patch.0b3cc6bf1be3@nixpkgs.nixlore.dev>
In-Reply-To: <551294@nixpkgs.nixlore.dev>
References: <551294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551294/commits/0b3cc6bf1be3695e0cf04b98860e4be1021e665f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/harbor-python/default.nix  | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/harbor-python/default.nix

diff --git a/pkgs/development/python-modules/harbor-python/default.nix b/pkgs/development/python-modules/harbor-python/default.nix
new file mode 100644
index 000000000000..7a601cadc82d
--- /dev/null
+++ b/pkgs/development/python-modules/harbor-python/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  aiomqtt,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pydantic,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "harbor-python";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Harbor-Systems";
+    repo = "harbor-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sdC7b355JlkliTXiPbSPKykRQ8QJ83CVEMoT53+lVj8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiomqtt
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "harbor" ];
+
+  meta = {
+    description = "Async local client for Harbor Sleep Cameras";
+    homepage = "https://github.com/Harbor-Systems/harbor-python";
+    changelog = "https://github.com/Harbor-Systems/harbor-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36ca233e4685..b973856fe4e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7433,6 +7433,8 @@ self: super: with self; {
 
   hap-python = callPackage ../development/python-modules/hap-python { };
 
+  harbor-python = callPackage ../development/python-modules/harbor-python { };
+
   harlequin-bigquery = callPackage ../development/python-modules/harlequin-bigquery { };
 
   harlequin-postgres = callPackage ../development/python-modules/harlequin-postgres { };
