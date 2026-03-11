From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.json-timeseries: init at 0.1.7
Date: Wed, 11 Mar 2026 00:47:36 +0000
Message-ID: <498684.patch.c26f7ab07798@nixpkgs.nixlore.dev>
In-Reply-To: <498684@nixpkgs.nixlore.dev>
References: <498684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498684/commits/c26f7ab07798b9f19021cff321928964f75a9e7a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../json-timeseries/default.nix               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/json-timeseries/default.nix

diff --git a/pkgs/development/python-modules/json-timeseries/default.nix b/pkgs/development/python-modules/json-timeseries/default.nix
new file mode 100644
index 000000000000..654b3d559933
--- /dev/null
+++ b/pkgs/development/python-modules/json-timeseries/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  python-dateutil,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage {
+  pname = "json-timeseries";
+  version = "0.1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "slaxor505";
+    repo = "json-timeseries-py";
+    # asked upstream for tags
+    # https://github.com/slaxor505/json-timeseries-py/issues/2
+    rev = "d5a4f6307ce38f790c2594c3eae0f64bbc7c353e";
+    hash = "sha256-5+eS+e6d61CBIqBXFaIQta95nenF5XK2mA9pQ+Rj0vQ=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ python-dateutil ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "json_timeseries" ];
+
+  meta = {
+    description = "JSON Time Series (JTS) spec Python library";
+    homepage = "https://github.com/slaxor505/json-timeseries-py";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eff1c6141994..3799af6a409b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7919,6 +7919,8 @@ self: super: with self; {
 
   json-stream-rs-tokenizer = callPackage ../development/python-modules/json-stream-rs-tokenizer { };
 
+  json-timeseries = callPackage ../development/python-modules/json-timeseries { };
+
   json-tricks = callPackage ../development/python-modules/json-tricks { };
 
   json2html = callPackage ../development/python-modules/json2html { };
