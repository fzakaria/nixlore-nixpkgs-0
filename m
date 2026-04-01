From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.sbvirtualdisplay: init at 1.4.0
Date: Wed, 01 Apr 2026 21:20:11 +0000
Message-ID: <505822.patch.8a17a2d40d23@nixpkgs.nixlore.dev>
In-Reply-To: <505822@nixpkgs.nixlore.dev>
References: <505822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505822/commits/8a17a2d40d23ace6cc22e13a0e266f6d8efb24e5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sbvirtualdisplay/default.nix              | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/sbvirtualdisplay/default.nix

diff --git a/pkgs/development/python-modules/sbvirtualdisplay/default.nix b/pkgs/development/python-modules/sbvirtualdisplay/default.nix
new file mode 100644
index 000000000000..c47c7bc27042
--- /dev/null
+++ b/pkgs/development/python-modules/sbvirtualdisplay/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  pytestCheckHook,
+  xvfb,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sbvirtualdisplay";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mdmintz";
+    repo = "sbVirtualDisplay";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nQ77OKU/1Eif0mS1hF45YGfuFBVJeZ6kmQQnC0z/u0s=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    xvfb
+  ];
+
+  pythonImportsCheck = [ "sbvirtualdisplay" ];
+
+  meta = {
+    changelog = "https://github.com/mdmintz/sbVirtualDisplay/releases/tag/v${finalAttrs.version}";
+    description = "Customized pyvirtualdisplay for use with SeleniumBase automation";
+    homepage = "https://github.com/mdmintz/sbVirtualDisplay";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      pyrox0
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fad89e29f2b9..eb7a31f4304b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17235,6 +17235,8 @@ self: super: with self; {
 
   sbom4files = callPackage ../development/python-modules/sbom4files { };
 
+  sbvirtualdisplay = callPackage ../development/python-modules/sbvirtualdisplay { };
+
   scalar-fastapi = callPackage ../development/python-modules/scalar-fastapi { };
 
   scalene = callPackage ../development/python-modules/scalene { };
