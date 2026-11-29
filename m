From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.pydevccu: drop
Date: Sun, 29 Nov 2026 22:44:46 +0000
Message-ID: <595263.patch.0132138f1a44@nixpkgs.nixlore.dev>
In-Reply-To: <595263@nixpkgs.nixlore.dev>
References: <595263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595263/commits/0132138f1a4449b4598231ca98ce706ab9f68f34
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydevccu/default.nix       | 49 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pydevccu/default.nix

diff --git a/pkgs/development/python-modules/pydevccu/default.nix b/pkgs/development/python-modules/pydevccu/default.nix
deleted file mode 100644
index 04cb70a7b0ce..000000000000
--- a/pkgs/development/python-modules/pydevccu/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  orjson,
-  pytest-asyncio,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "pydevccu";
-  version = "0.2.6";
-  pyproject = true;
-
-  disabled = pythonOlder "3.13";
-
-  src = fetchFromGitHub {
-    owner = "SukramJ";
-    repo = "pydevccu";
-    tag = finalAttrs.version;
-    hash = "sha256-1cQcDXLRL5S57cM+JCUNy82E3KVq6hMTE27AIIWfsC8=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  optional-dependencies = {
-    fast = [ orjson ];
-  };
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "pydevccu" ];
-
-  meta = {
-    description = "HomeMatic CCU XML-RPC Server with fake devices";
-    homepage = "https://github.com/SukramJ/pydevccu";
-    changelog = "https://github.com/SukramJ/pydevccu/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 42f399f97351..e517c5c4373c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -583,6 +583,7 @@ mapAliases {
   PyChromecast = throw "'PyChromecast' has been renamed to/replaced by 'pychromecast'"; # Converted to throw 2025-10-29
   pycrc = throw "'pycrc' has been removed because its source is unavailable"; # Added 2025-12-22
   pycxx = cxx; # Added 2026-10-31
+  pydevccu = throw "'pydevccu' has been removed because aiohomematic replaced it with 'godevccu'"; # added 2026-11-29
   pydns = throw "'pydns' has been renamed to/replaced by 'py3dns'"; # Converted to throw 2025-10-29
   pyechonest = throw "pyechonest was removed because it was broken and unmaintained"; # added 2025-08-26
   pyeiscp = throw "'pyeiscp' was removed because it was an unmaintained leaf package."; # added 2026-01-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae933f4122a8..b85c46bd8541 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15118,8 +15118,6 @@ self: super: with self; {
 
   pydes = callPackage ../development/python-modules/pydes { };
 
-  pydevccu = callPackage ../development/python-modules/pydevccu { };
-
   pydevd = callPackage ../development/python-modules/pydevd { };
 
   pydevtool = callPackage ../development/python-modules/pydevtool { };
