From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mvg: init at 1.6.0
Date: Thu, 26 Feb 2026 05:49:22 +0000
Message-ID: <494247.patch.11fb284137a8@nixpkgs.nixlore.dev>
In-Reply-To: <494247@nixpkgs.nixlore.dev>
References: <494247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494247/commits/11fb284137a8e81f6e63bd6180693f07af03695e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mvg/default.nix            | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/mvg/default.nix

diff --git a/pkgs/development/python-modules/mvg/default.nix b/pkgs/development/python-modules/mvg/default.nix
new file mode 100644
index 000000000000..eedd919f10e8
--- /dev/null
+++ b/pkgs/development/python-modules/mvg/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  furl,
+  hatchling,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mvg";
+  version = "1.6.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-jpk6DUaQYtL7OHDOznhgAp0N8qao0wQI5benfPXwhJI=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    furl
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # tests require network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "mvg" ];
+
+  meta = {
+    description = "An unofficial interface to timetable information of the Münchner Verkehrsgesellschaft (MVG)";
+    homepage = "https://github.com/mondbaron/mvg";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 018d05fc4efd..bfef624dfb18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10288,6 +10288,8 @@ self: super: with self; {
 
   mutf8 = callPackage ../development/python-modules/mutf8 { };
 
+  mvg = callPackage ../development/python-modules/mvg { };
+
   mwcli = callPackage ../development/python-modules/mwcli { };
 
   mwclient = callPackage ../development/python-modules/mwclient { };
