From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.obspec: init at 0.1.0
Date: Tue, 31 Mar 2026 14:26:17 +0000
Message-ID: <505365.patch.74fa42ae539c@nixpkgs.nixlore.dev>
In-Reply-To: <505365@nixpkgs.nixlore.dev>
References: <505365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505365/commits/74fa42ae539c7af9ee6d22f4e0ccd4c1c16d1d16
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/obspec/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/obspec/default.nix

diff --git a/pkgs/development/python-modules/obspec/default.nix b/pkgs/development/python-modules/obspec/default.nix
new file mode 100644
index 000000000000..a684b0e34537
--- /dev/null
+++ b/pkgs/development/python-modules/obspec/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+
+  # build system
+  hatchling,
+
+  # dependencies
+  typing-extensions,
+
+  # test dependencies
+  pytest,
+  pytest-mypy-plugins,
+  mypy,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "obspec";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "developmentseed";
+    repo = "obspec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zO2T189WUl1HJkBLrGpArS5NoFNpEchWfjJQJEME5W8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "obspec" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mypy
+  ];
+
+  checkInputs = [
+    pytest-mypy-plugins
+  ];
+
+  meta = {
+    description = "Object storage interface definitions for Python";
+    homepage = "http://developmentseed.org/obspec/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ autra ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62f1694ede0a..922331fda58b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11319,6 +11319,8 @@ self: super: with self; {
 
   obsidian-media = callPackage ../development/python-modules/obsidian-media { };
 
+  obspec = callPackage ../development/python-modules/obspec { };
+
   obspy = callPackage ../development/python-modules/obspy { };
 
   obstore = callPackage ../development/python-modules/obstore { };
