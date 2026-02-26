From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysaunum: init at 0.5.0
Date: Thu, 26 Feb 2026 19:25:57 +0000
Message-ID: <494463.patch.402eb53843f8@nixpkgs.nixlore.dev>
In-Reply-To: <494463@nixpkgs.nixlore.dev>
References: <494463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494463/commits/402eb53843f858f23a98d2939a0ef6d51fec99f9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysaunum/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysaunum/default.nix

diff --git a/pkgs/development/python-modules/pysaunum/default.nix b/pkgs/development/python-modules/pysaunum/default.nix
new file mode 100644
index 000000000000..9c97b665b580
--- /dev/null
+++ b/pkgs/development/python-modules/pysaunum/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pymodbus,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-timeout,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pysaunum";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mettolen";
+    repo = "pysaunum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0O/U79265YCr3iauVxXL0NRjVy7TZhlfUV3idfYa3fc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pymodbus ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-timeout
+  ];
+
+  pythonImportsCheck = [ "pysaunum" ];
+
+  meta = {
+    description = "Python library for controlling Saunum sauna controllers via Modbus TCP";
+    homepage = "https://github.com/mettolen/pysaunum";
+    changelog = "https://github.com/mettolen/pysaunum/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bffdd977ba0f..71251fef20f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14839,6 +14839,8 @@ self: super: with self; {
 
   pysatochip = callPackage ../development/python-modules/pysatochip { };
 
+  pysaunum = callPackage ../development/python-modules/pysaunum { };
+
   pysbd = callPackage ../development/python-modules/pysbd { };
 
   pysc2 = callPackage ../development/python-modules/pysc2 { };
