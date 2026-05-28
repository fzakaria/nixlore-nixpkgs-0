From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pytak: init at 7.3.10
Date: Thu, 28 May 2026 20:42:51 +0000
Message-ID: <525346.patch.37925c30d66b@nixpkgs.nixlore.dev>
In-Reply-To: <525346@nixpkgs.nixlore.dev>
References: <525346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525346/commits/37925c30d66b88d56644f2732ce7959ddb4f7b33
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytak/default.nix          | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytak/default.nix

diff --git a/pkgs/development/python-modules/pytak/default.nix b/pkgs/development/python-modules/pytak/default.nix
new file mode 100644
index 000000000000..f3e9739cb46f
--- /dev/null
+++ b/pkgs/development/python-modules/pytak/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+  aiohttp,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytak";
+  version = "7.3.10";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "snstac";
+    repo = "pytak";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LHiIRNVasgeKXqPPyYZ9TUbZYqatPxbkp904NRzXOlA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    aiohttp
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  disabledTests = [
+    # require network access -> Network is unreachable
+    "test_protocol_factory_udp_multicast"
+    "test_protocol_factory_udp_multicast_wo"
+    "test_protocol_factory_udp_multicast_ro"
+  ];
+
+  pythonImportsCheck = [ "pytak" ];
+
+  meta = {
+    description = "Python package for rapid Team Awareness Kit (TAK) integration";
+    homepage = "https://pytak.readthedocs.io";
+    changelog = "https://github.com/snstac/pytak/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c758eae7bd90..f4c35f3714d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16353,6 +16353,8 @@ self: super: with self; {
 
   pytaglib = callPackage ../development/python-modules/pytaglib { };
 
+  pytak = callPackage ../development/python-modules/pytak { };
+
   pytango = callPackage ../development/python-modules/pytango { };
 
   pytankerkoenig = callPackage ../development/python-modules/pytankerkoenig { };
