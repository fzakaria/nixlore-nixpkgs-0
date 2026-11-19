From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] types-pyasn1: init at 0.6.0.20261113
Date: Thu, 19 Nov 2026 13:21:49 +0000
Message-ID: <590465.patch.34003cbaf168@nixpkgs.nixlore.dev>
In-Reply-To: <590465@nixpkgs.nixlore.dev>
References: <590465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590465/commits/34003cbaf168c24b78cc650c63c8297bf2d7f90f
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 .../python-modules/types-pyasn1/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-pyasn1/default.nix

diff --git a/pkgs/development/python-modules/types-pyasn1/default.nix b/pkgs/development/python-modules/types-pyasn1/default.nix
new file mode 100644
index 000000000000..c88121d9dcda
--- /dev/null
+++ b/pkgs/development/python-modules/types-pyasn1/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "types-pyasn1";
+  version = "0.6.0.20261113";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types_pyasn1";
+    inherit (finalAttrs) version;
+    hash = "sha256-1tSAupV9Jw7W2Pk9h1KUu5lu0HPWmuw3mIKX5LUFfWM=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyasn1-stubs" ];
+
+  meta = {
+    description = "Typing stubs for pyasn1";
+    homepage = "https://github.com/python/typeshed";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dmfrpro ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 027c287a0eb9..b9556551ae7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22146,6 +22146,8 @@ self: super: with self; {
 
   types-psycopg2 = callPackage ../development/python-modules/types-psycopg2 { };
 
+  types-pyasn1 = callPackage ../development/python-modules/types-pyasn1 { };
+
   types-pyopenssl = callPackage ../development/python-modules/types-pyopenssl { };
 
   types-python-dateutil = callPackage ../development/python-modules/types-python-dateutil { };
