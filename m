From: "gesperon" <gesperon@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.keeper-secrets-manager-core: init at 17.0.0
Date: Mon, 10 Nov 2025 16:16:58 +0000
Message-ID: <460390.patch.50a08258c76e@nixpkgs.nixlore.dev>
In-Reply-To: <460390@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390/commits/50a08258c76ebc0671c47b087f03e7a6ba72dc8d
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../keeper-secrets-manager-core/default.nix   | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-secrets-manager-core/default.nix

diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
new file mode 100644
index 000000000000..3416f59d78a9
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  cffi,
+  cryptography,
+  importlib-metadata,
+  requests,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "keeper-secrets-manager-core";
+  version = "17.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Keeper-Security";
+    repo = "secrets-manager";
+    rev = "release/sdk/python/core/v${version}";
+    hash = "sha256-kYEZOI3ucpLHjWHjvCit/NOJyBjzQ6PEtvAk3Z+NDlg=";
+  };
+
+  sourceRoot = "${src.name}/sdk/python/core";
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cffi
+    cryptography
+    importlib-metadata
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  doCheck = true;
+  pythonImportsCheck = [
+    "keeper_secrets_manager_core"
+  ];
+
+  meta = {
+    description = "Keeper Secrets Manager Python SDK";
+    homepage = "https://github.com/Keeper-Security/secrets-manager/tree/master/sdk/python/core";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gesperon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5749d69bc2fd..9b5f6cb7c44f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8195,6 +8195,10 @@ self: super: with self; {
 
   keepalive = callPackage ../development/python-modules/keepalive { };
 
+  keeper-secrets-manager-core =
+    callPackage ../development/python-modules/keeper-secrets-manager-core
+      { };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   keepkey-agent = callPackage ../development/python-modules/keepkey-agent { };
