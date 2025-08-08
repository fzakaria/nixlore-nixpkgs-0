From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.oathtool: init at 2.4.0
Date: Fri, 08 Aug 2025 05:47:16 +0000
Message-ID: <431927.patch.16ae57087a91@nixpkgs.nixlore.dev>
In-Reply-To: <431927@nixpkgs.nixlore.dev>
References: <431927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431927/commits/16ae57087a91a72b3312139667a8a601f1b7ec31
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oathtool/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/oathtool/default.nix

diff --git a/pkgs/development/python-modules/oathtool/default.nix b/pkgs/development/python-modules/oathtool/default.nix
new file mode 100644
index 000000000000..b34a57d8e9d2
--- /dev/null
+++ b/pkgs/development/python-modules/oathtool/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  autocommand,
+  importlib-resources,
+  path,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "oathtool";
+  version = "2.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jaraco";
+    repo = "oathtool";
+    tag = "v${version}";
+    hash = "sha256-Qa4/fVa7Ws8t42MxZpEVKI7Wyux/uN77VP0JBnrmgq0=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    autocommand
+    path
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "oathtool" ];
+
+  meta = {
+    description = "One-time password generator";
+    homepage = "https://github.com/jaraco/oathtool";
+    changelog = "https://github.com/jaraco/oathtool/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb1a3d6e0f12..32c16ebe0bef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10573,6 +10573,8 @@ self: super: with self; {
 
   oath = callPackage ../development/python-modules/oath { };
 
+  oathtool = callPackage ../development/python-modules/oathtool { };
+
   oauth2-client = callPackage ../development/python-modules/oauth2-client { };
 
   oauth2client = callPackage ../development/python-modules/oauth2client { };
