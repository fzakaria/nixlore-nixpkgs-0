From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-openpyxl: init at 3.1.5.20250809
Date: Mon, 11 Aug 2025 10:03:02 +0000
Message-ID: <432766.patch.cc00a7168ca7@nixpkgs.nixlore.dev>
In-Reply-To: <432766@nixpkgs.nixlore.dev>
References: <432766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432766/commits/cc00a7168ca7ddce5db9dccb481c36c28669ceea
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-openpyxl/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-openpyxl/default.nix

diff --git a/pkgs/development/python-modules/types-openpyxl/default.nix b/pkgs/development/python-modules/types-openpyxl/default.nix
new file mode 100644
index 000000000000..a9f852dc39a8
--- /dev/null
+++ b/pkgs/development/python-modules/types-openpyxl/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "types-openpyxl";
+  version = "3.1.5.20250809";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types_openpyxl";
+    inherit (finalAttrs) version;
+    hash = "sha256-SVNvoYo6i1Z7bSZx0zAdjCQOwvG895UQ9LrZ+skjLL0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "openpyxl-stubs" ];
+
+  meta = {
+    description = "Typing stubs for openpyxl";
+    homepage = "https://github.com/python/typeshed";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.me-and ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 17d60b664927..7c3bdb4bd8df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19929,6 +19929,8 @@ self: super: with self; {
 
   types-mysqlclient = callPackage ../development/python-modules/types-mysqlclient { };
 
+  types-openpyxl = callPackage ../development/python-modules/types-openpyxl { };
+
   types-pillow = callPackage ../development/python-modules/types-pillow { };
 
   types-protobuf = callPackage ../development/python-modules/types-protobuf { };
