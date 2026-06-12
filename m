From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.dbgpu: init at 2025.12
Date: Fri, 12 Jun 2026 14:07:47 +0000
Message-ID: <531043.patch.4a20f5cbc360@nixpkgs.nixlore.dev>
In-Reply-To: <531043@nixpkgs.nixlore.dev>
References: <531043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531043/commits/4a20f5cbc36035457f24db275b40eda55e9888e4
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c48ddafb964cdd623545314f589ac3e1023f8225)
---
 .../python-modules/dbgpu/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbgpu/default.nix

diff --git a/pkgs/development/python-modules/dbgpu/default.nix b/pkgs/development/python-modules/dbgpu/default.nix
new file mode 100644
index 000000000000..ee31a2e407a3
--- /dev/null
+++ b/pkgs/development/python-modules/dbgpu/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  setuptools,
+
+  click,
+  pydantic,
+
+  thefuzz,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dbgpu";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-1KL9w2/1/yrzfo/Yo+B0CrKvc8xeD9oZn9/z1vFob04=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    pydantic
+  ];
+
+  optional-dependencies = {
+    fuzz = [ thefuzz ];
+  };
+
+  pythonImportsCheck = [ "dbgpu" ];
+
+  meta = {
+    description = "A small, easy-to-use open source database of over 2000 GPUs with architecture, manufacturing, API support and performance details";
+    homepage = "https://github.com/painebenjamin/dbgpu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jaredmontoya ];
+    mainProgram = "dbgpu";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f31ae9c35a3..f6a3cefee6ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3708,6 +3708,8 @@ self: super: with self; {
 
   dbglib = callPackage ../development/python-modules/dbglib { };
 
+  dbgpu = callPackage ../development/python-modules/dbgpu { };
+
   dbt-adapters = callPackage ../development/python-modules/dbt-adapters { };
 
   dbt-bigquery = callPackage ../development/python-modules/dbt-bigquery { };
