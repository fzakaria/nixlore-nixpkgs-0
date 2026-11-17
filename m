From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyforeca: init at 0.4.0
Date: Tue, 17 Nov 2026 16:41:21 +0000
Message-ID: <589578.patch.7ec49a65831b@nixpkgs.nixlore.dev>
In-Reply-To: <589578@nixpkgs.nixlore.dev>
References: <589578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589578/commits/7ec49a65831b02803a6fb558789754bc47ab96a6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyforeca/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyforeca/default.nix

diff --git a/pkgs/development/python-modules/pyforeca/default.nix b/pkgs/development/python-modules/pyforeca/default.nix
new file mode 100644
index 000000000000..6bb1b4240d48
--- /dev/null
+++ b/pkgs/development/python-modules/pyforeca/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pythonOlder,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyforeca";
+  version = "0.4.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "foreca-dev";
+    repo = "pyforeca";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hqtBfg92u0yxhT24R1KehsF0GL2YFzvTgpRtsXUeJv0=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyforeca" ];
+
+  meta = {
+    description = "Async Python client for the Foreca Weather API";
+    homepage = "https://github.com/foreca-dev/pyforeca";
+    changelog = "https://github.com/foreca-dev/pyforeca/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..71df624b39ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15260,6 +15260,8 @@ self: super: with self; {
 
   pyfnip = callPackage ../development/python-modules/pyfnip { };
 
+  pyforeca = callPackage ../development/python-modules/pyforeca { };
+
   pyforked-daapd = callPackage ../development/python-modules/pyforked-daapd { };
 
   pyformlang = callPackage ../development/python-modules/pyformlang { };
