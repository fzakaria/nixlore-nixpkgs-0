From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.sonic-client: init at 1.0.0
Date: Mon, 25 May 2026 02:49:24 +0000
Message-ID: <523852.patch.8c099c904e39@nixpkgs.nixlore.dev>
In-Reply-To: <523852@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852/commits/8c099c904e39a3deb3f60b531392c4381754d1b4
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pyrox <pyrox@pyrox.dev>
---
 .../python-modules/sonic-client/default.nix   | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/sonic-client/default.nix

diff --git a/pkgs/development/python-modules/sonic-client/default.nix b/pkgs/development/python-modules/sonic-client/default.nix
new file mode 100644
index 000000000000..c6074fc55b3a
--- /dev/null
+++ b/pkgs/development/python-modules/sonic-client/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sonic-client";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "sonic-client";
+    inherit (finalAttrs) version;
+    hash = "sha256-/jJMc1RnBIjthIR/amcn08tfs2dcubYTltz1cg5aymY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  # No tests shipped in the PyPI sdist
+  doCheck = false;
+
+  pythonImportsCheck = [ "sonic" ];
+
+  meta = {
+    description = "Python client for sonic search backend";
+    homepage = "https://github.com/xmonader/python-sonic-client";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34865296f4e5..284b3ef3e4da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19891,6 +19891,8 @@ self: super: with self; {
 
   somweb = callPackage ../development/python-modules/somweb { };
 
+  sonic-client = callPackage ../development/python-modules/sonic-client { };
+
   sonos-websocket = callPackage ../development/python-modules/sonos-websocket { };
 
   sopel = callPackage ../development/python-modules/sopel { };
