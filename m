From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.udsoncan: init at 1.25.1
Date: Tue, 03 Feb 2026 20:05:14 +0000
Message-ID: <486665.patch.aad6b742d1b7@nixpkgs.nixlore.dev>
In-Reply-To: <486665@nixpkgs.nixlore.dev>
References: <486665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486665/commits/aad6b742d1b76a670d540c8bd703542c86a9b8b2
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/udsoncan/default.nix       | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/udsoncan/default.nix

diff --git a/pkgs/development/python-modules/udsoncan/default.nix b/pkgs/development/python-modules/udsoncan/default.nix
new file mode 100644
index 000000000000..3406f8fbc9a5
--- /dev/null
+++ b/pkgs/development/python-modules/udsoncan/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "udsoncan";
+  version = "1.25.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pylessard";
+    repo = "python-udsoncan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+0AUGsaIH0uArK5wDaMvL60VHPB5T89afJQh5Qq//mE=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "udsoncan" ];
+
+  meta = {
+    description = "Implementation of the Unified Diagnostic Services (UDS) protocol defined by ISO-14229";
+    homepage = "https://udsoncan.readthedocs.io/en/v${finalAttrs.version}/";
+    changelog = "https://github.com/pylessard/python-udsoncan/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RossSmyth ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e77a8185f943..ee088d7fca86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20031,6 +20031,8 @@ self: super: with self; {
 
   udatetime = callPackage ../development/python-modules/udatetime { };
 
+  udsoncan = callPackage ../development/python-modules/udsoncan { };
+
   ueagle = callPackage ../development/python-modules/ueagle { };
 
   ueberzug = callPackage ../development/python-modules/ueberzug {
