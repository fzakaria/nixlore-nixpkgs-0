From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.adsbcot: init at 9.0.1
Date: Thu, 28 May 2026 20:42:54 +0000
Message-ID: <525346.patch.ddabbe15e75c@nixpkgs.nixlore.dev>
In-Reply-To: <525346@nixpkgs.nixlore.dev>
References: <525346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525346/commits/ddabbe15e75ca4d46ea10bf3a10d7c727edca0ca
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adsbcot/default.nix        | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/adsbcot/default.nix

diff --git a/pkgs/development/python-modules/adsbcot/default.nix b/pkgs/development/python-modules/adsbcot/default.nix
new file mode 100644
index 000000000000..2d58a591b977
--- /dev/null
+++ b/pkgs/development/python-modules/adsbcot/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytak,
+  aircot,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "adsbcot";
+  version = "9.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "snstac";
+    repo = "adsbcot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pOSeWwNrqF4OGL/b6cz8W1+e+jz7ShmoF5WEcKl3y2E=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pytak
+    aircot
+    websockets
+  ];
+
+  pythonRelaxDeps = [ "websockets" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  disabledTests = [
+    # broken upstream, see https://github.com/snstac/adsbcot/issues/61
+    "test_adsb_to_cot_xml"
+    "test_adsb_to_cot_with_known_craft"
+  ];
+
+  pythonImportsCheck = [ "adsbcot" ];
+
+  meta = {
+    description = "Display Aircraft in TAK - ADS-B to TAK Gateway";
+    homepage = "https://adsbcot.readthedocs.io";
+    changelog = "https://github.com/snstac/adsbcot/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ff05438b42..c65e852e4b97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -116,6 +116,8 @@ self: super: with self; {
 
   adlfs = callPackage ../development/python-modules/adlfs { };
 
+  adsbcot = callPackage ../development/python-modules/adsbcot { };
+
   advantage-air = callPackage ../development/python-modules/advantage-air { };
 
   aeidon = callPackage ../development/python-modules/aeidon { };
