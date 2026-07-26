From: "Hobr" <mail@hobr.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] {python3Packages.,}harbor-rewardkit: init at 0.1.7
Date: Sun, 26 Jul 2026 09:31:28 +0000
Message-ID: <545885.patch.be1272fca75a@nixpkgs.nixlore.dev>
In-Reply-To: <545885@nixpkgs.nixlore.dev>
References: <545885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545885/commits/be1272fca75a9c1d4c23dfe7b6c4ba7fb1f5df64
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.6-sol)
---
 pkgs/by-name/ha/harbor-rewardkit/package.nix  |  3 +
 .../harbor-rewardkit/default.nix              | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ha/harbor-rewardkit/package.nix
 create mode 100644 pkgs/development/python-modules/harbor-rewardkit/default.nix

diff --git a/pkgs/by-name/ha/harbor-rewardkit/package.nix b/pkgs/by-name/ha/harbor-rewardkit/package.nix
new file mode 100644
index 000000000000..34658a35b828
--- /dev/null
+++ b/pkgs/by-name/ha/harbor-rewardkit/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.harbor-rewardkit
diff --git a/pkgs/development/python-modules/harbor-rewardkit/default.nix b/pkgs/development/python-modules/harbor-rewardkit/default.nix
new file mode 100644
index 000000000000..15106e7cb926
--- /dev/null
+++ b/pkgs/development/python-modules/harbor-rewardkit/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  litellm,
+
+  # optional-dependencies
+  markitdown,
+  pillow,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "harbor-rewardkit";
+  version = "0.1.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "harbor-framework";
+    repo = "harbor";
+    tag = "v0.20.0";
+    hash = "sha256-uV7aWuRw+KuyGkA9srhEioZ8YWH8PzwYx5SQ7BUdV6E=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/rewardkit";
+
+  # Nixpkgs has a newer uv-build than upstream allows.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.10.8,<0.11.0' 'uv_build>=0.10.8'
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ litellm ];
+
+  optional-dependencies = {
+    documents = [ markitdown ];
+    image = [ pillow ];
+    all = [
+      markitdown
+      pillow
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "rewardkit" ];
+
+  meta = {
+    description = "Toolkit for defining and running task verifiers";
+    homepage = "https://github.com/harbor-framework/harbor/tree/main/packages/rewardkit";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.hobr ];
+    mainProgram = "rewardkit";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ae5937d2aa7..9a7b453615b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7435,6 +7435,8 @@ self: super: with self; {
 
   hap-python = callPackage ../development/python-modules/hap-python { };
 
+  harbor-rewardkit = callPackage ../development/python-modules/harbor-rewardkit { };
+
   harlequin-bigquery = callPackage ../development/python-modules/harlequin-bigquery { };
 
   harlequin-postgres = callPackage ../development/python-modules/harlequin-postgres { };
