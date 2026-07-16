From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytanque: init at 0.2.2
Date: Thu, 16 Jul 2026 16:53:31 +0000
Message-ID: <542647.patch.7cbc850a16e2@nixpkgs.nixlore.dev>
In-Reply-To: <542647@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647/commits/7cbc850a16e2c14efd6c5a1c5b42a4b7e782ce6b
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
Assisted-by: Claude Code (Claude Opus 5)
---
 .../python-modules/pytanque/default.nix       | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytanque/default.nix

diff --git a/pkgs/development/python-modules/pytanque/default.nix b/pkgs/development/python-modules/pytanque/default.nix
new file mode 100644
index 000000000000..e36ce19196e9
--- /dev/null
+++ b/pkgs/development/python-modules/pytanque/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  requests,
+  typing-extensions,
+
+  # tests
+  rocqPackages,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytanque";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LLM4Rocq";
+    repo = "pytanque";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1Hae21BuMdE6MjRdiBO7fcsuS4HzahOdLLhynAUox3I=";
+  };
+
+  # The tests hardcode 127.0.0.1:8765 and reuse any pet-server already
+  # listening there. macOS has no network namespaces, so the python3.13 and
+  # python3.14 builds drive each other's server. Drop once released upstream:
+  # https://github.com/LLM4Rocq/pytanque/pull/19
+  patches = [
+    (fetchpatch2 {
+      name = "tests-per-session-port.patch";
+      url = "https://github.com/remix7531/pytanque/commit/e772dbfa4d23cb4f14b0e9270c1685b289f20683.patch?full_index=1";
+      hash = "sha256-6zZsDWoZmn5oM3usCX/jwqAFJYWTeu3UTZM2Edg6ZtM=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    # coq-lsp provides the pet and pet-server binaries the tests drive.
+    rocqPackages.coq-lsp
+    rocqPackages.coq
+    pytestCheckHook
+  ];
+
+  # Every test loads examples/foo.v, which needs the stdlib that Rocq 9.0 split
+  # out. Without it pet serves a failed document and the assertions stay green.
+  # The setup hook fires over buildInputs, so stdlib has to be a checkInput.
+  checkInputs = [ rocqPackages.stdlib ];
+
+  # The suite spawns pet-server on the loopback and drives it over TCP.
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "pytanque" ];
+
+  meta = {
+    description = "Python client for the Petanque JSON-RPC interface to coq-lsp";
+    homepage = "https://github.com/LLM4Rocq/pytanque";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ remix7531 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0b60a05fbbe..fb4421f1bfdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16355,6 +16355,8 @@ self: super: with self; {
 
   pytankerkoenig = callPackage ../development/python-modules/pytankerkoenig { };
 
+  pytanque = callPackage ../development/python-modules/pytanque { };
+
   pytap2 = callPackage ../development/python-modules/pytap2 { };
 
   pytapo = callPackage ../development/python-modules/pytapo { };
