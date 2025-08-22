From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.apksigtool: init at 0.1.0
Date: Fri, 22 Aug 2025 17:25:13 +0000
Message-ID: <435936.patch.3e1367d27838@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936/commits/3e1367d278381c575276bb9957bab94d34cc7af9
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apksigtool/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/apksigtool/default.nix

diff --git a/pkgs/development/python-modules/apksigtool/default.nix b/pkgs/development/python-modules/apksigtool/default.nix
new file mode 100644
index 000000000000..7b8d2f82717d
--- /dev/null
+++ b/pkgs/development/python-modules/apksigtool/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  apksigcopier,
+  asn1crypto,
+  click,
+  cryptography,
+  simplejson,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "apksigtool";
+  version = "0.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "obfusk";
+    repo = "apksigtool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-22dQLH9iMy+UqC90fGZ0STpU55+922SzQTR+dztl6R8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    apksigcopier
+    asn1crypto
+    click
+    cryptography
+    simplejson
+  ];
+
+  # upstream only ships shell based tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "apksigtool" ];
+
+  meta = {
+    description = "Tool to parse/verify/clean/sign android apk";
+    homepage = "https://github.com/obfusk/apksigtool";
+    changelog = "https://github.com/obfusk/apksigtool/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cbb277e1564f..483b8fd067e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1217,6 +1217,8 @@ self: super: with self; {
 
   apkinspector = callPackage ../development/python-modules/apkinspector { };
 
+  apksigtool = callPackage ../development/python-modules/apksigtool { };
+
   aplpy = callPackage ../development/python-modules/aplpy { };
 
   apollo-fpga = callPackage ../development/python-modules/apollo-fpga { };
