From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] python3Packages.greenback: init at 1.2.1
Date: Sun, 17 Aug 2025 11:42:08 +0000
Message-ID: <434461.patch.af47bd53b675@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/af47bd53b67539a7dd51e9a5da4de5be003ae103
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/greenback/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/greenback/default.nix

diff --git a/pkgs/development/python-modules/greenback/default.nix b/pkgs/development/python-modules/greenback/default.nix
new file mode 100644
index 000000000000..fcf90d4ce115
--- /dev/null
+++ b/pkgs/development/python-modules/greenback/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  asgiref,
+  greenlet,
+  importlib-metadata,
+  outcome,
+  setuptools,
+  sniffio,
+}:
+
+buildPythonPackage rec {
+  pname = "greenback";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "oremanj";
+    repo = "greenback";
+    tag = "v${version}";
+    hash = "sha256-u7kihdE5EH3Xbq4dQGY4ojiootjw3muYnoI7d2MrMkE=";
+  };
+
+  build-system = [
+    importlib-metadata
+    setuptools
+  ];
+
+  dependencies = [
+    asgiref
+    greenlet
+    outcome
+    sniffio
+  ];
+
+  pythonImportsCheck = [ "greenback" ];
+
+  meta = {
+    description = "Use anyio and asyncio from synchronous code";
+    homepage = "https://github.com/oremanj/greenback";
+    changelog = "https://github.com/oremanj/greenback/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60009f33a1cf..cd7ea6ef5339 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6578,6 +6578,8 @@ self: super: with self; {
 
   green = callPackage ../development/python-modules/green { };
 
+  greenback = callPackage ../development/python-modules/greenback { };
+
   greeneye-monitor = callPackage ../development/python-modules/greeneye-monitor { };
 
   # built-in for pypi
