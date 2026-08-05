From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubexhunt: init at 2.1
Date: Wed, 05 Aug 2026 19:56:26 +0000
Message-ID: <549651.patch.5a4b9a757de3@nixpkgs.nixlore.dev>
In-Reply-To: <549651@nixpkgs.nixlore.dev>
References: <549651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549651/commits/5a4b9a757de39333d02f09945c63d6ad68d348f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kubernetes security assessment toolkit

https://github.com/mr-xhunt/kubeXhunt
---
 pkgs/by-name/ku/kubexhunt/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubexhunt/package.nix

diff --git a/pkgs/by-name/ku/kubexhunt/package.nix b/pkgs/by-name/ku/kubexhunt/package.nix
new file mode 100644
index 000000000000..700b99f407c2
--- /dev/null
+++ b/pkgs/by-name/ku/kubexhunt/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "kubexhunt";
+  version = "2.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mr-xhunt";
+    repo = "kubeXhunt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MknzQhNLtuiW89TBYYU00xGgYZEbIKqMNk9I1SvzDzs=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    azure-identity
+    boto3
+    google-cloud-iam
+    neo4j
+    jinja2
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-cov-stub
+    pytestCheckHook
+    safety
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  pythonImportsCheck = [ "kubexhunt" ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kubernetes security assessment toolkit";
+    homepage = "https://github.com/mr-xhunt/kubeXhunt";
+    changelog = "https://github.com/mr-xhunt/kubeXhunt/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "kubexhunt";
+  };
+})
