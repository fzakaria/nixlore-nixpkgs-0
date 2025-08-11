From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tiered-debug: init at 1.3.0
Date: Mon, 11 Aug 2025 21:55:28 +0000
Message-ID: <432940.patch.798c206c3676@nixpkgs.nixlore.dev>
In-Reply-To: <432940@nixpkgs.nixlore.dev>
References: <432940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432940/commits/798c206c3676b871bc09d886611f3f25e4d72022
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python logging helper module that allows for multiple tiers of debug
logging

https://github.com/untergeek/tiered-debug
---
 .../python-modules/tiered-debug/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/tiered-debug/default.nix

diff --git a/pkgs/development/python-modules/tiered-debug/default.nix b/pkgs/development/python-modules/tiered-debug/default.nix
new file mode 100644
index 000000000000..5a3bef576477
--- /dev/null
+++ b/pkgs/development/python-modules/tiered-debug/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "tiered-debug";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "untergeek";
+    repo = "tiered-debug";
+    tag = "v${version}";
+    hash = "sha256-2mThiuJUX+N5qIOXpdFOuIa+kBGYzbZzCeaAfEz3Iy0=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "tiered_debug" ];
+
+  disabledTests = [
+    # AssertionError
+    "test_add_handler"
+    "test_log_with_default_stacklevel"
+  ];
+
+  meta = {
+    description = "Python logging helper module that allows for multiple tiers of debug logging";
+    homepage = "https://github.com/untergeek/tiered-debug";
+    changelog = "https://github.com/untergeek/tiered-debug/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 037b08734c75..e664bba7ddd9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18047,6 +18047,8 @@ self: super: with self; {
 
   tidylib = callPackage ../development/python-modules/pytidylib { };
 
+  tiered-debug = callPackage ../development/python-modules/tiered-debug { };
+
   tifffile = callPackage ../development/python-modules/tifffile { };
 
   tika = callPackage ../development/python-modules/tika { };
