From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.types-regex: init at 2025.9.1.20250903
Date: Sun, 14 Sep 2025 17:52:11 +0000
Message-ID: <442963.patch.a2b1feab7461@nixpkgs.nixlore.dev>
In-Reply-To: <442963@nixpkgs.nixlore.dev>
References: <442963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442963/commits/a2b1feab7461c2af0f87016650cf7daa3c1f3468
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-regex/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-regex/default.nix

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
new file mode 100644
index 000000000000..5925a5b27e56
--- /dev/null
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "types-regex";
+  version = "2025.9.1.20250903";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types_regex";
+    inherit version;
+    hash = "sha256-IwEW9ktcCLBhCdlQCG5V/ICbiipdE+gCGKx880+arIQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "regex-stubs"
+  ];
+
+  meta = {
+    description = "Typing stubs for regex";
+    homepage = "https://github.com/python/typeshed";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dwoffinden ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3988689286d1..3d72d63c3cd0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19294,6 +19294,8 @@ self: super: with self; {
 
   types-redis = callPackage ../development/python-modules/types-redis { };
 
+  types-regex = callPackage ../development/python-modules/types-regex { };
+
   types-requests = callPackage ../development/python-modules/types-requests { };
 
   types-retry = callPackage ../development/python-modules/types-retry { };
