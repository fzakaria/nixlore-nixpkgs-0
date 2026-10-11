From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioaxlevpp: init at 0.2.0
Date: Sun, 11 Oct 2026 22:01:13 +0000
Message-ID: <572983.patch.df86dcc08231@nixpkgs.nixlore.dev>
In-Reply-To: <572983@nixpkgs.nixlore.dev>
References: <572983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572983/commits/df86dcc08231c1b111c6eed900a13b3c772e8b96
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioaxlevpp/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioaxlevpp/default.nix

diff --git a/pkgs/development/python-modules/aioaxlevpp/default.nix b/pkgs/development/python-modules/aioaxlevpp/default.nix
new file mode 100644
index 000000000000..d2cd4896066c
--- /dev/null
+++ b/pkgs/development/python-modules/aioaxlevpp/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioaxlevpp";
+  version = "0.2.0";
+  pyproject = true;
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "Herbertmt978";
+    repo = "python-axle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B1jNKZtz4jQ5XPBDZ9wfHk3HEAr4t2PwMJ201cOc638=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aioaxlevpp" ];
+
+  meta = {
+    description = "Asynchronous client for Axle Energy Home Assistant grid events";
+    homepage = "https://github.com/Herbertmt978/python-axle";
+    changelog = "https://github.com/Herbertmt978/python-axle/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..448b859f5b22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -240,6 +240,8 @@ self: super: with self; {
 
   aioautomower = callPackage ../development/python-modules/aioautomower { };
 
+  aioaxlevpp = callPackage ../development/python-modules/aioaxlevpp { };
+
   aioazuredevops = callPackage ../development/python-modules/aioazuredevops { };
 
   aiobafi6 = callPackage ../development/python-modules/aiobafi6 { };
