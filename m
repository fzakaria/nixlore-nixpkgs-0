From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] python3Packages.retryhttp: init at 1.3.1
Date: Sun, 17 Aug 2025 11:42:07 +0000
Message-ID: <434461.patch.f96cdc8f978a@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/f96cdc8f978adfe69819e295d2de7fab15747d2a
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/retryhttp/default.nix      | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/retryhttp/default.nix

diff --git a/pkgs/development/python-modules/retryhttp/default.nix b/pkgs/development/python-modules/retryhttp/default.nix
new file mode 100644
index 000000000000..8cc37882c709
--- /dev/null
+++ b/pkgs/development/python-modules/retryhttp/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build system
+  setuptools,
+  setuptools-scm,
+  # runtime
+  httpx,
+  pydantic,
+  requests,
+  tenacity,
+  types-requests,
+}:
+
+buildPythonPackage rec {
+  pname = "retryhttp";
+  version = "1.3.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "austind";
+    repo = "retryhttp";
+    tag = "release/v${version}";
+    hash = "sha256-Jz073CTeIfPjcOQUGdb6/Q5OfEXZW5hTiEPKrfAK0Gg=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    httpx
+    pydantic
+    requests
+    tenacity
+    types-requests
+  ];
+
+  pythonImportsCheck = [ "retryhttp" ];
+
+  meta = {
+    description = "Retry potentially transient HTTP errors in Python";
+    homepage = "https://github.com/austind/retryhttp";
+    changelog = "https://github.com/austind/retryhttp/releases/tag/release%2Fv${version}";
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5846bd415e0e..60009f33a1cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16482,6 +16482,8 @@ self: super: with self; {
 
   retry2 = callPackage ../development/python-modules/retry2 { };
 
+  retryhttp = callPackage ../development/python-modules/retryhttp { };
+
   retrying = callPackage ../development/python-modules/retrying { };
 
   returns = callPackage ../development/python-modules/returns { };
