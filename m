From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.textual-drivers: init at 0.10.2
Date: Wed, 09 Sep 2026 09:18:34 +0000
Message-ID: <561542.patch.ef5de816ec27@nixpkgs.nixlore.dev>
In-Reply-To: <561542@nixpkgs.nixlore.dev>
References: <561542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561542/commits/ef5de816ec2733da4ab4b421c8b88a641261c198
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-drivers/default.nix               | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-drivers/default.nix

diff --git a/pkgs/development/python-modules/textual-drivers/default.nix b/pkgs/development/python-modules/textual-drivers/default.nix
new file mode 100644
index 000000000000..a90fc43cefe3
--- /dev/null
+++ b/pkgs/development/python-modules/textual-drivers/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  textual,
+
+  # tests
+  pytest-benchmark,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "textual-drivers";
+  version = "0.10.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "NSPC911";
+    repo = "textual-drivers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zEsjBVa+G9Qq+Hfcuq7nFcji+3tD+rmFlzHAmamRZC8=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.11.16,<0.12.0' 'uv_build>=0.11.16'
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    textual
+  ];
+
+  nativeCheckInputs = [
+    pytest-benchmark
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "textual_drivers" ];
+
+  meta = {
+    changelog = "https://github.com/NSPC911/textual-drivers/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/NSPC911/textual-drivers";
+    description = "Additional terminal drivers for Textual applications";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kangazero ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0173706741e8..bc9ad19f47a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20575,6 +20575,8 @@ self: super: with self; {
 
   textual-dev = callPackage ../development/python-modules/textual-dev { };
 
+  textual-drivers = callPackage ../development/python-modules/textual-drivers { };
+
   textual-fastdatatable = callPackage ../development/python-modules/textual-fastdatatable { };
 
   textual-image = callPackage ../development/python-modules/textual-image { };
