From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.pycrdt-store: init at 0.1.3b1
Date: Wed, 12 Nov 2025 18:40:16 +0000
Message-ID: <461008.patch.63c81066c924@nixpkgs.nixlore.dev>
In-Reply-To: <461008@nixpkgs.nixlore.dev>
References: <461008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461008/commits/63c81066c92412a7faad0a95ec3097a844387b8c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycrdt-store/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycrdt-store/default.nix

diff --git a/pkgs/development/python-modules/pycrdt-store/default.nix b/pkgs/development/python-modules/pycrdt-store/default.nix
new file mode 100644
index 000000000000..366927807d94
--- /dev/null
+++ b/pkgs/development/python-modules/pycrdt-store/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  anyio,
+  pycrdt,
+  sqlite-anyio,
+
+  # tests
+  pytestCheckHook,
+  trio,
+}:
+
+buildPythonPackage rec {
+  pname = "pycrdt-store";
+  version = "0.1.3b1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "y-crdt";
+    repo = "pycrdt-store";
+    tag = version;
+    hash = "sha256-UMLR30PqtPUlD6z7VTPl7ZkSSw4HkmO5bUa/lSeFFoE=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    anyio
+    pycrdt
+    sqlite-anyio
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    trio
+  ];
+
+  pythonImportsCheck = [ "pycrdt.store" ];
+
+  meta = {
+    description = "Persistent storage for pycrdt";
+    homepage = "https://github.com/y-crdt/pycrdt-store";
+    changelog = "https://github.com/y-crdt/pycrdt-store/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 703c3e6fd857..e78afda49617 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12921,6 +12921,8 @@ self: super: with self; {
 
   pycrdt = callPackage ../development/python-modules/pycrdt { };
 
+  pycrdt-store = callPackage ../development/python-modules/pycrdt-store { };
+
   pycrdt-websocket = callPackage ../development/python-modules/pycrdt-websocket { };
 
   pycritty = callPackage ../development/python-modules/pycritty { };
