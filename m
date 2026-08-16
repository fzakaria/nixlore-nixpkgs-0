From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.types-jsonschema: init at 4.26.0.20260518
Date: Sun, 16 Aug 2026 22:53:49 +0000
Message-ID: <553463.patch.d0b19e1b972b@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/d0b19e1b972b2e08c6628fb7a31cd18066b6c0d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../types-jsonschema/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-jsonschema/default.nix

diff --git a/pkgs/development/python-modules/types-jsonschema/default.nix b/pkgs/development/python-modules/types-jsonschema/default.nix
new file mode 100644
index 000000000000..5af11420f696
--- /dev/null
+++ b/pkgs/development/python-modules/types-jsonschema/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+  referencing,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "types-jsonschema";
+  version = "4.26.0.20260518";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types_jsonschema";
+    inherit (finalAttrs) version;
+    hash = "sha256-4d1T3JemT17M3W+pg5Zm4Ju1AKjrui22/a8XifrqgaY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ referencing ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Typing stubs for jsonschema";
+    homepage = "https://github.com/python/typeshed";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16e793e8372e..f7dfc0fdf56a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21635,6 +21635,8 @@ self: super: with self; {
 
   types-jinja2 = callPackage ../development/python-modules/types-jinja2 { };
 
+  types-jsonschema = callPackage ../development/python-modules/types-jsonschema { };
+
   types-lxml = callPackage ../development/python-modules/types-lxml { };
 
   types-markdown = callPackage ../development/python-modules/types-markdown { };
