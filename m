From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.e2b-dockerfile-utils: init at 0.1.1
Date: Sat, 24 Oct 2026 12:49:43 +0000
Message-ID: <578312.patch.fbf22638e112@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312/commits/fbf22638e112c67ae420f0fadf3398920efabe2c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E2B Dockerfile utils

https://github.com/e2b-dev/E2B/
---
 .../e2b-dockerfile-utils/default.nix          | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/e2b-dockerfile-utils/default.nix

diff --git a/pkgs/development/python-modules/e2b-dockerfile-utils/default.nix b/pkgs/development/python-modules/e2b-dockerfile-utils/default.nix
new file mode 100644
index 000000000000..95964437963f
--- /dev/null
+++ b/pkgs/development/python-modules/e2b-dockerfile-utils/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "e2b-dockerfile-utils";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "e2b-dev";
+    repo = "E2B";
+    tag = "@e2b/python-sdk@${finalAttrs.version}";
+    hash = "sha256-+phem2IV9lc+V5j5wEpAcH4364wjX8bzOjjWGuvsA0Q=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/dockerfile-utils-python";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.13.4,<0.14.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "e2b_dockerfile_utils" ];
+
+  meta = {
+    description = "E2B Dockerfile utils";
+    homepage = "https://github.com/e2b-dev/E2B/blob/main/packages/python-sdk";
+    changelog = "https://github.com/e2b-dev/E2B/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      mishushakov
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7be755c05e25..5fb7bdfb437b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5424,6 +5424,8 @@ self: super: with self; {
 
   e2b-code-interpreter = callPackage ../development/python-modules/e2b-code-interpreter { };
 
+  e2b-dockerfile-utils = callPackage ../development/python-modules/e2b-dockerfile-utils { };
+
   e3-core = callPackage ../development/python-modules/e3-core { };
 
   e3-testsuite = callPackage ../development/python-modules/e3-testsuite { };
