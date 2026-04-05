From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.chess-com-api: init at 1.1.0
Date: Sun, 05 Apr 2026 00:18:23 +0000
Message-ID: <506797.patch.0d960fa17a4c@nixpkgs.nixlore.dev>
In-Reply-To: <506797@nixpkgs.nixlore.dev>
References: <506797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506797/commits/0d960fa17a4c057f8099412ee1bf3f8207cbfa95
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chess-com-api/default.nix  | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/chess-com-api/default.nix

diff --git a/pkgs/development/python-modules/chess-com-api/default.nix b/pkgs/development/python-modules/chess-com-api/default.nix
new file mode 100644
index 000000000000..94be25991aaf
--- /dev/null
+++ b/pkgs/development/python-modules/chess-com-api/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  aiohttp,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-mock,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "chess-com-api";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Stupidoodle";
+    repo = "chess-com-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/84rDQwD1Qxl1x7AOF6KFTYqYOdqQyzuhgiz5gArMmo=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-mock
+  ];
+
+  disabledTestPaths = [
+    # require network access
+    "tests/test_client.py"
+    "tests/test_integration.py"
+  ];
+
+  pythonImportsCheck = [ "chess_com_api" ];
+
+  meta = {
+    description = "An async Python wrapper for the Chess.com API";
+    homepage = "https://github.com/Stupidoodle/chess-com-api";
+    changelog = "https://github.com/Stupidoodle/chess-com-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d08f34e023de..1a5131369101 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2689,6 +2689,8 @@ self: super: with self; {
 
   chess = callPackage ../development/python-modules/chess { };
 
+  chess-com-api = callPackage ../development/python-modules/chess-com-api { };
+
   chevron = callPackage ../development/python-modules/chevron { };
 
   chex = callPackage ../development/python-modules/chex { };
