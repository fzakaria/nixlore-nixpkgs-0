From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python314Packages.pyflac: init at 3.0.0
Date: Thu, 23 Apr 2026 01:18:58 +0000
Message-ID: <512613.patch.4a792e7f4e6a@nixpkgs.nixlore.dev>
In-Reply-To: <512613@nixpkgs.nixlore.dev>
References: <512613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512613/commits/4a792e7f4e6abbed6d70dd61b4eb52e047ab0d08
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyflac/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyflac/default.nix

diff --git a/pkgs/development/python-modules/pyflac/default.nix b/pkgs/development/python-modules/pyflac/default.nix
new file mode 100644
index 000000000000..599fd0573f13
--- /dev/null
+++ b/pkgs/development/python-modules/pyflac/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  cffi,
+  fetchFromGitHub,
+  numpy,
+  pytestCheckHook,
+  setuptools,
+  soundfile,
+  stdenv,
+  unixtools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyflac";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sonos";
+    repo = "pyFLAC";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PA9ARch1MwBhLlTIIM+pXHc10pg0PM/uEHfwQ5e5MNI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cffi
+    numpy
+    soundfile
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    unixtools.procps # for sysctl
+  ];
+
+  preCheck = ''
+    rm -r pyflac
+  '';
+
+  pythonImportsCheck = [ "pyflac" ];
+
+  meta = {
+    description = "Wrapper for libFLAC";
+    homepage = "https://github.com/sonos/pyFLAC/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd249d189c54..1a12878ebcf6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13858,6 +13858,8 @@ self: super: with self; {
 
   pyfireservicerota = callPackage ../development/python-modules/pyfireservicerota { };
 
+  pyflac = callPackage ../development/python-modules/pyflac { };
+
   pyflakes = callPackage ../development/python-modules/pyflakes { };
 
   pyflexit = callPackage ../development/python-modules/pyflexit { };
