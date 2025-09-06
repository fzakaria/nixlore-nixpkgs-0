From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.neohubapi: init at 3.1
Date: Sat, 06 Sep 2025 13:05:01 +0000
Message-ID: <440662.patch.6c5e1dba2279@nixpkgs.nixlore.dev>
In-Reply-To: <440662@nixpkgs.nixlore.dev>
References: <440662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440662/commits/6c5e1dba22797af0a7587a1f5fe31be6fea86c1c
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neohubapi/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/neohubapi/default.nix

diff --git a/pkgs/development/python-modules/neohubapi/default.nix b/pkgs/development/python-modules/neohubapi/default.nix
new file mode 100644
index 000000000000..768d406b2f9d
--- /dev/null
+++ b/pkgs/development/python-modules/neohubapi/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  async-property,
+  pytest-asyncio,
+  setuptools,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "neohubapi";
+  version = "3.1";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "neohubapi";
+    repo = "neohubapi";
+    rev = "v${version}";
+    hash = "sha256-niRDUiKtpDq6mTlSln2tMrUDN2WRaRRbQQk3gaRIAUc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    async-property
+    websockets
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [
+    "neohubapi"
+  ];
+
+  meta = {
+    description = "Async library to communicate with Heatmiser NeoHub 2 API";
+    homepage = "https://gitlab.com/neohubapi/neohubapi/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51f92164079b..cff108413ba1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10319,6 +10319,8 @@ self: super: with self; {
 
   neo4j = callPackage ../development/python-modules/neo4j { };
 
+  neohubapi = callPackage ../development/python-modules/neohubapi { };
+
   neoteroi-mkdocs = callPackage ../development/python-modules/neoteroi-mkdocs { };
 
   nessclient = callPackage ../development/python-modules/nessclient { };
