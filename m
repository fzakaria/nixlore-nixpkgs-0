From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pretix.plugins.vrpayment-wero: init at 1.0.0
Date: Thu, 29 Oct 2026 10:57:21 +0000
Message-ID: <580463.patch.da510a3586b2@nixpkgs.nixlore.dev>
In-Reply-To: <580463@nixpkgs.nixlore.dev>
References: <580463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580463/commits/da510a3586b274746f2754dd5ecaedcd38d16df3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pretix/plugins/vrpayment-wero/package.nix | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/vrpayment-wero/package.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/vrpayment-wero/package.nix b/pkgs/by-name/pr/pretix/plugins/vrpayment-wero/package.nix
new file mode 100644
index 000000000000..5641883deefc
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/vrpayment-wero/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  pretix-plugin-build,
+  setuptools,
+
+  # tests
+  pretix,
+  pytest-django,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pretix-vrpayment-wero";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-vrpayment-wero";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OI0+BS3G6n5FAPhOD3pf1iKmr88HtaUARb7OB5MWWC4=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pretix
+    pytest-django
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=pretix.testutils.settings
+  '';
+
+  pythonImportsCheck = [
+    "pretix_vrpayment_wero"
+  ];
+
+  meta = {
+    changelog = "https://github.com/pretix/pretix-vrpayment-wero/releases/tag/${finalAttrs.src.tag}";
+    description = "Accept WERO payments through VR Payment, the payment service provider of Volksbanken Raiffeisenbanken";
+    homepage = "https://github.com/pretix/pretix-vrpayment-wero";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
