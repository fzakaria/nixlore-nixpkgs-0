From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.broadlink-async: init at 1.2.0
Date: Fri, 06 Nov 2026 01:23:30 +0000
Message-ID: <583840.patch.10c2a97ef244@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/10c2a97ef244feee923e2ada6d56e99ce1fb1323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../broadlink-async/default.nix               | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/broadlink-async/default.nix

diff --git a/pkgs/development/python-modules/broadlink-async/default.nix b/pkgs/development/python-modules/broadlink-async/default.nix
new file mode 100644
index 000000000000..4db2a5313295
--- /dev/null
+++ b/pkgs/development/python-modules/broadlink-async/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "broadlink-async";
+  version = "1.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "DAB-LABS";
+    repo = "broadlink-async";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AyiyiYUUl1n0rs9CpeeigXo8ArpFDJwoSVmJt8zk484=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ cryptography ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "broadlink_async" ];
+
+  meta = {
+    description = "Python API for controlling Broadlink devices";
+    homepage = "https://github.com/DAB-LABS/broadlink-async";
+    changelog = "https://github.com/DAB-LABS/broadlink-async/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae49a1dcc139..13c9287f5137 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2722,6 +2722,8 @@ self: super: with self; {
 
   broadlink = callPackage ../development/python-modules/broadlink { };
 
+  broadlink-async = callPackage ../development/python-modules/broadlink-async { };
+
   brother = callPackage ../development/python-modules/brother { };
 
   brother-ql-next = callPackage ../development/python-modules/brother-ql-next { };
