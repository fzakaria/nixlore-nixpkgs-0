From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.giskard-core: init at 1.0.1
Date: Tue, 08 Sep 2026 17:15:24 +0000
Message-ID: <561333.patch.98a41bdf4f3c@nixpkgs.nixlore.dev>
In-Reply-To: <561333@nixpkgs.nixlore.dev>
References: <561333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561333/commits/98a41bdf4f3c3c7a736415913088077436c5be5e
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giskard-core/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/giskard-core/default.nix

diff --git a/pkgs/development/python-modules/giskard-core/default.nix b/pkgs/development/python-modules/giskard-core/default.nix
new file mode 100644
index 000000000000..4bf581872bb2
--- /dev/null
+++ b/pkgs/development/python-modules/giskard-core/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  posthog,
+  pydantic,
+
+  # tests
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "giskard-core";
+  version = "1.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "Giskard-AI";
+    repo = "giskard-oss";
+    tag = "giskard-core/v${finalAttrs.version}";
+    hash = "sha256-YakcXz1LIffZKF4AYOkbrRjL75iVvK+ERKVpUuX7UNU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libs/giskard-core";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    posthog
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "giskard.core" ];
+
+  meta = {
+    description = "Core utilities and components of the Giskard libraries";
+    homepage = "https://github.com/Giskard-AI/giskard-oss";
+    changelog = "https://github.com/Giskard-AI/giskard-oss/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gquetel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 957fa2e6a271..35b7ebf199dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6839,6 +6839,8 @@ self: super: with self; {
 
   gipc = callPackage ../development/python-modules/gipc { };
 
+  giskard-core = callPackage ../development/python-modules/giskard-core { };
+
   git-annex-adapter = callPackage ../development/python-modules/git-annex-adapter { };
 
   git-dummy = callPackage ../development/python-modules/git-dummy { };
