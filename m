From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rfcat: 2.0.1 -> 3.0.0
Date: Sun, 16 Aug 2026 08:24:37 +0000
Message-ID: <553256.patch.16355b6625b0@nixpkgs.nixlore.dev>
In-Reply-To: <553256@nixpkgs.nixlore.dev>
References: <553256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553256/commits/16355b6625b0e9687d617290e857a689dd8ae0b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/atlas0fd00m/rfcat/compare/v2.0.1...v3.0.0

Changelog: https://github.com/atlas0fd00m/rfcat/releases/tag/v3.0.0
---
 .../python-modules/rfcat/default.nix          | 35 +++++++++++--------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
index 689706172c31..b6f05ed30928 100644
--- a/pkgs/development/python-modules/rfcat/default.nix
+++ b/pkgs/development/python-modules/rfcat/default.nix
@@ -3,39 +3,43 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  future,
   ipython,
   numpy,
   pyserial,
-  pyusb,
   pytestCheckHook,
+  pyusb,
+  setuptools,
   udevCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rfcat";
-  version = "2.0.1";
-  format = "setuptools";
+  version = "3.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atlas0fd00m";
     repo = "rfcat";
-    tag = "v${version}";
-    hash = "sha256-hdRsVbDXRC1EOhBoFJ9T5ZE6hwOgDWSdN5sIpxJ0x3E=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nkm+TECg39PRygcS4PqIUY3ckJHdGbV+qcMFJvTDWcs=";
   };
 
-  propagatedBuildInputs = [
-    future
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'RFCAT_VERSION,' '"${finalAttrs.version}",'
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ udevCheckHook ];
+
+  dependencies = [
     ipython
     numpy
     pyserial
     pyusb
   ];
 
-  nativeBuildInputs = [
-    udevCheckHook
-  ];
-
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/etc/udev/rules.d
     cp etc/udev/rules.d/20-rfcat.rules $out/etc/udev/rules.d
@@ -48,8 +52,9 @@ buildPythonPackage rec {
   meta = {
     description = "Swiss Army knife of sub-GHz ISM band radio";
     homepage = "https://github.com/atlas0fd00m/rfcat";
+    changelog = "https://github.com/atlas0fd00m/rfcat/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
-    changelog = "https://github.com/atlas0fd00m/rfcat/releases/tag/v${version}";
+    mainProgram = "rfcat";
   };
-}
+})
