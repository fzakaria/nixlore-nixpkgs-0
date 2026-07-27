From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tomlrt: init at 2.2.0
Date: Mon, 27 Jul 2026 02:58:14 +0000
Message-ID: <546147.patch.debf201cd3c4@nixpkgs.nixlore.dev>
In-Reply-To: <546147@nixpkgs.nixlore.dev>
References: <546147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546147/commits/debf201cd3c472c0aaf8421e8e826108dfe9c14f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tomlrt/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/tomlrt/default.nix

diff --git a/pkgs/development/python-modules/tomlrt/default.nix b/pkgs/development/python-modules/tomlrt/default.nix
new file mode 100644
index 000000000000..9f2d1ff03cca
--- /dev/null
+++ b/pkgs/development/python-modules/tomlrt/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchPypi,
+  hatchling,
+  typing-extensions,
+  buildPythonPackage,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tomlrt";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-5lKT84Rl6pz8kKZveOFHuxBqi9veF3N76abxtzicXuo=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = lib.optionals (pythonOlder "3.12") [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "tomlrt" ];
+
+  meta = {
+    description = "A format-preserving TOML reader and writer for Python";
+    homepage = "https://github.com/dimbleby/tomlrt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fab74470676..4cba4ea8d840 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20438,6 +20438,8 @@ self: super: with self; {
 
   tomlkit = callPackage ../development/python-modules/tomlkit { };
 
+  tomlrt = callPackage ../development/python-modules/tomlrt { };
+
   toolz = callPackage ../development/python-modules/toolz { };
 
   toonapi = callPackage ../development/python-modules/toonapi { };
