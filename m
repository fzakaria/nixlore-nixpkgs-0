From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.kicost-digikey-api-v4: init 0.1.3
Date: Sun, 08 Mar 2026 15:22:10 +0000
Message-ID: <497933.patch.7aaa6d57f09b@nixpkgs.nixlore.dev>
In-Reply-To: <497933@nixpkgs.nixlore.dev>
References: <497933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497933/commits/7aaa6d57f09bc3ab64ee48ec41eb0ea52fd41647
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kicost-digikey-api-v4/default.nix         | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicost-digikey-api-v4/default.nix

diff --git a/pkgs/development/python-modules/kicost-digikey-api-v4/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v4/default.nix
new file mode 100644
index 000000000000..39568d70ce75
--- /dev/null
+++ b/pkgs/development/python-modules/kicost-digikey-api-v4/default.nix
@@ -0,0 +1,70 @@
+{
+  buildPythonPackage,
+  certifi,
+  distutils,
+  fetchFromGitHub,
+  inflection,
+  lib,
+  pyopenssl,
+  pytestCheckHook,
+  python-dateutil,
+  setuptools,
+  six,
+  tldextract,
+  requests,
+  urllib3,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kicost-digikey-api-v4";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "set-soft";
+    repo = "kicost-digikey-api-v4";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-0IpimgrxguI8Y7mwrHpG42bvbWPR/dukFRicbz3Olow=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  # Dependencies as specified in setup.py
+  dependencies = [
+    certifi
+    distutils
+    inflection
+    pyopenssl
+    python-dateutil
+    requests
+    six
+    tldextract
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+  ];
+
+  # Add this block to skip the test file that requires external config
+  pytestFlags = [
+    "--ignore=test_production.py"
+  ];
+
+  # Disable pytest because the only available tests require external config/network
+  doCheck = false;
+  pythonImportsCheck = [ "kicost_digikey_api_v4" ];
+
+  meta = {
+    changelog = "https://github.com/set-soft/kicost-digikey-api-v3/releases/tag/v${finalAttrs.src.tag}";
+    description = "KiCost plugin for the Digikey PartSearch API V4";
+    homepage = "https://github.com/set-soft/kicost-digikey-api-v4";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93360c36724f..453d94a6e6b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8395,6 +8395,8 @@ self: super: with self; {
 
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
 
+  kicost-digikey-api-v4 = callPackage ../development/python-modules/kicost-digikey-api-v4 { };
+
   kinparse = callPackage ../development/python-modules/kinparse { };
 
   kiosker-python-api = callPackage ../development/python-modules/kiosker-python-api { };
