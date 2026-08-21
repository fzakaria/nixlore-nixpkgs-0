From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pyloudnorm: init at 0.2.0
Date: Fri, 21 Aug 2026 02:33:05 +0000
Message-ID: <554903.patch.6204b152f515@nixpkgs.nixlore.dev>
In-Reply-To: <554903@nixpkgs.nixlore.dev>
References: <554903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554903/commits/6204b152f515a2c03b906730c65a588121f0bc37
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyloudnorm/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyloudnorm/default.nix

diff --git a/pkgs/development/python-modules/pyloudnorm/default.nix b/pkgs/development/python-modules/pyloudnorm/default.nix
new file mode 100644
index 000000000000..3c13fb3bf5bc
--- /dev/null
+++ b/pkgs/development/python-modules/pyloudnorm/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  numpy,
+  pytestCheckHook,
+  scipy,
+  setuptools,
+  soundfile,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyloudnorm";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "csteinmetz1";
+    repo = "pyloudnorm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-47CU/veoOQYv5G1QBm3F+j7ltmVvcWSY4hQWtaC6WEI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    soundfile
+  ];
+
+  pythonImportsCheck = [ "pyloudnorm" ];
+
+  meta = {
+    description = "Implementation of ITU-R BS.1770-4 loudness algorithm in Python";
+    homepage = "https://github.com/csteinmetz1/pyloudnorm";
+    changelog = "https://github.com/csteinmetz1/pyloudnorm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7996585d833..294293ceb57e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15308,6 +15308,8 @@ self: super: with self; {
 
   pylookyloo = callPackage ../development/python-modules/pylookyloo { };
 
+  pyloudnorm = callPackage ../development/python-modules/pyloudnorm { };
+
   pylpsd = callPackage ../development/python-modules/pylpsd { };
 
   pylru = callPackage ../development/python-modules/pylru { };
