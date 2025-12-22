From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sdbus: modernize
Date: Mon, 22 Dec 2025 18:28:27 +0000
Message-ID: <473382.patch.868e6e5f2ac6@nixpkgs.nixlore.dev>
In-Reply-To: <473382@nixpkgs.nixlore.dev>
References: <473382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473382/commits/868e6e5f2ac6dd4a1770637d4f1ee9a76f731453
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sdbus/default.nix          | 42 +++++++++++++------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sdbus/default.nix b/pkgs/development/python-modules/sdbus/default.nix
index f94786379a0a..f5f9b193c265 100644
--- a/pkgs/development/python-modules/sdbus/default.nix
+++ b/pkgs/development/python-modules/sdbus/default.nix
@@ -2,31 +2,49 @@
   pkgs,
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pkg-config,
+  dbus,
+  setuptools,
+  pytestCheckHook,
 }:
 
-let
+buildPythonPackage (finalAttrs: {
   pname = "sdbus";
   version = "0.14.2";
-in
-buildPythonPackage {
-  format = "setuptools";
-  inherit pname version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-sdbus";
+    repo = "python-sdbus";
+    tag = finalAttrs.version;
+    hash = "sha256-vRz7RTSI5QjI48YnaC20mbOKl6+yXk/TrFicQ0MDR9Q=";
+  };
+
+  build-system = [ setuptools ];
 
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [ pkgs.systemd ];
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-T10TsZbh4d41MR67JWOjLeeRRRow9bmkiUUouph2ZBI=";
-  };
+  pythonImportsCheck = [ "sdbus" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    dbus
+  ];
+
+  disabledTestPaths = [
+    # try to access /var/lib/dbus/machine-id
+    "test/test_proxies.py::TestFreedesktopDbus::test_connection"
+    "test/test_sdbus_block.py::TestSync::test_sync"
+  ];
 
   meta = {
     description = "Modern Python library for D-Bus";
     homepage = "https://github.com/python-sdbus/python-sdbus";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ camelpunch ];
     platforms = lib.platforms.linux;
   };
-}
+})
