From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.asyncudp: init at 0.11.0
Date: Mon, 21 Sep 2026 11:47:58 +0000
Message-ID: <565514.patch.97c1b824492b@nixpkgs.nixlore.dev>
In-Reply-To: <565514@nixpkgs.nixlore.dev>
References: <565514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565514/commits/97c1b824492bd1620f4d451c46b512663eb7d5e6
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asyncio high level UDP sockets. Needed by rayforge, which is added in
this same pull request.

https://github.com/eerimoq/asyncudp

Assisted-by: Claude Code (claude-opus-5)
---
 .../python-modules/asyncudp/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyncudp/default.nix

diff --git a/pkgs/development/python-modules/asyncudp/default.nix b/pkgs/development/python-modules/asyncudp/default.nix
new file mode 100644
index 000000000000..b845135a8181
--- /dev/null
+++ b/pkgs/development/python-modules/asyncudp/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "asyncudp";
+  version = "0.11.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-yKtkWfTcjrxC9AHTvXLCpsaAjRDkIjHzngxDOsZGq/k=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "asyncudp" ];
+
+  meta = {
+    description = "Asyncio high level UDP sockets";
+    homepage = "https://github.com/eerimoq/asyncudp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kanagawamarcos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc5015690cec..6357c637b6e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1529,6 +1529,8 @@ self: super: with self; {
 
   asyncua = callPackage ../development/python-modules/asyncua { };
 
+  asyncudp = callPackage ../development/python-modules/asyncudp { };
+
   asyncwhois = callPackage ../development/python-modules/asyncwhois { };
 
   asysocks = callPackage ../development/python-modules/asysocks { };
