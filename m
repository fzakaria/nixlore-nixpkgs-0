From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] python3Packages.scaleway-core: init at 2.11.0
Date: Thu, 25 Jun 2026 23:27:46 +0000
Message-ID: <535426.patch.08abf742bca1@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/08abf742bca1fc63863a327d41561182c25b72bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integrate Scaleway with your Python applications

https://github.com/scaleway/scaleway-sdk-python
---
 .../python-modules/scaleway-core/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/scaleway-core/default.nix

diff --git a/pkgs/development/python-modules/scaleway-core/default.nix b/pkgs/development/python-modules/scaleway-core/default.nix
new file mode 100644
index 000000000000..ee31dc9e75a9
--- /dev/null
+++ b/pkgs/development/python-modules/scaleway-core/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  poetry-core,
+  pytestCheckHook,
+  python-dateutil,
+  pyyaml,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scaleway-core";
+  version = "2.11.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scaleway";
+    repo = "scaleway-sdk-python";
+    tag = finalAttrs.version;
+    hash = "sha256-v/dN0vLXr+vCobcrH9E6wXS61qMHsESHyL5BEpsJPkM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    python-dateutil
+    pyyaml
+    requests
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "scaleway_core" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Integrate Scaleway with your Python applications";
+    homepage = "https://github.com/scaleway/scaleway-sdk-python";
+    changelog = "https://github.com/scaleway/scaleway-sdk-python/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6edee2c99f2..97a43d047b4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17772,6 +17772,8 @@ self: super: with self; {
 
   scales = callPackage ../development/python-modules/scales { };
 
+  scaleway-core = callPackage ../development/python-modules/scaleway-core { };
+
   scalib = callPackage ../development/python-modules/scalib { };
 
   scancode-toolkit = callPackage ../development/python-modules/scancode-toolkit { };
