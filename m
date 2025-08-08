From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.monarchMoney: init at 0.1.15
Date: Fri, 08 Aug 2025 05:47:17 +0000
Message-ID: <431927.patch.c24808b933a5@nixpkgs.nixlore.dev>
In-Reply-To: <431927@nixpkgs.nixlore.dev>
References: <431927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431927/commits/c24808b933a57bdc1f52145d810207cb91e8468b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monarchmoney/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/monarchmoney/default.nix

diff --git a/pkgs/development/python-modules/monarchmoney/default.nix b/pkgs/development/python-modules/monarchmoney/default.nix
new file mode 100644
index 000000000000..aa59035ecda6
--- /dev/null
+++ b/pkgs/development/python-modules/monarchmoney/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  gql,
+  oathtool,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "monarchmoney";
+  version = "0.1.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hammem";
+    repo = "monarchmoney";
+    tag = "v${version}";
+    hash = "sha256-I5YCINwJqzdntVGn8T8Yx/cfWOtwgwvyt30swBLQHDo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    gql
+    oathtool
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "monarchmoney" ];
+
+  meta = {
+    description = "Python API for Monarch Money";
+    homepage = "https://github.com/hammem/monarchmoney";
+    changelog = "https://github.com/hammem/monarchmoney/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 32c16ebe0bef..3c6b93fe6d90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9453,6 +9453,8 @@ self: super: with self; {
 
   monai-deploy = callPackage ../development/python-modules/monai-deploy { };
 
+  monarchmoney = callPackage ../development/python-modules/monarchmoney { };
+
   monero = callPackage ../development/python-modules/monero { };
 
   mongodict = callPackage ../development/python-modules/mongodict { };
