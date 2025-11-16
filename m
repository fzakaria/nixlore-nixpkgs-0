From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.types-webencodings: init at 0.5.0.20251108
Date: Sun, 16 Nov 2025 22:11:11 +0000
Message-ID: <462398.patch.9988c02d49af@nixpkgs.nixlore.dev>
In-Reply-To: <462398@nixpkgs.nixlore.dev>
References: <462398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462398/commits/9988c02d49afbad15082a58129075a8c47e4ae67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typing stubs for webencodings

https://pypi.org/project/types-webencodings/
---
 .../types-webencodings/default.nix            | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-webencodings/default.nix

diff --git a/pkgs/development/python-modules/types-webencodings/default.nix b/pkgs/development/python-modules/types-webencodings/default.nix
new file mode 100644
index 000000000000..976a306d7518
--- /dev/null
+++ b/pkgs/development/python-modules/types-webencodings/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "types-webencodings";
+  version = "0.5.0.20251108";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types_webencodings";
+    inherit version;
+    hash = "sha256-I3jizszO09QbteITh1hue1MF4RUZ/GsGWcYp8jsuXeQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "webencodings-stubs" ];
+
+  meta = {
+    description = "Typing stubs for webencodings";
+    homepage = "https://pypi.org/project/types-webencodings/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c329b9451f48..d59b5823ba4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19593,6 +19593,8 @@ self: super: with self; {
 
   types-urllib3 = callPackage ../development/python-modules/types-urllib3 { };
 
+  types-webencodings = callPackage ../development/python-modules/types-webencodings { };
+
   types-xxhash = callPackage ../development/python-modules/types-xxhash { };
 
   typesentry = callPackage ../development/python-modules/typesentry { };
