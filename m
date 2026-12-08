From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.keeper-secrets-manager-core: init at 18.0.0
Date: Tue, 08 Dec 2026 13:51:41 +0000
Message-ID: <599253.patch.f1687620e35f@nixpkgs.nixlore.dev>
In-Reply-To: <599253@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253/commits/f1687620e35fd01af8a6f98d4aa89a65a570d0ae
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Keeper-Security/secrets-manager

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../keeper-secrets-manager-core/default.nix   | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-secrets-manager-core/default.nix

diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
new file mode 100644
index 000000000000..6c441697a721
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  setuptools,
+  certifi,
+  cryptography,
+  idna,
+  requests,
+  urllib3,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "keeper-secrets-manager-core";
+  version = "18.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Keeper-Security";
+    repo = "secrets-manager";
+    tag = "python-sdk-v${finalAttrs.version}";
+    hash = "sha256-Yz0wv3X0F65vDRvIuQbLn1gVJnZI30t+ctPqxCNoIzA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/sdk/python/core";
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "urllib3" ];
+
+  dependencies = [
+    certifi
+    cryptography
+    idna
+    requests
+    urllib3
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "keeper_secrets_manager_core" ];
+
+  # the monorepo also tags the other SDKs
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=python-sdk-v(.*)" ];
+  };
+
+  meta = {
+    description = "Python SDK for Keeper Secrets Manager";
+    homepage = "https://github.com/Keeper-Security/secrets-manager";
+    changelog = "https://github.com/Keeper-Security/secrets-manager/releases/tag/python-sdk-v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29afeac639a2..9393acbc106f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9352,6 +9352,10 @@ self: super: with self; {
     inherit (pkgs) zstd;
   };
 
+  keeper-secrets-manager-core =
+    callPackage ../development/python-modules/keeper-secrets-manager-core
+      { };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   kegtron-ble = callPackage ../development/python-modules/kegtron-ble { };
