From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.psutil: cleanup
Date: Thu, 01 Oct 2026 08:44:06 +0000
Message-ID: <568941.patch.ce503b9613d8@nixpkgs.nixlore.dev>
In-Reply-To: <568941@nixpkgs.nixlore.dev>
References: <568941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568941/commits/ce503b9613d8f7497bc47edcc48ee286c3ed86d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/psutil/default.nix         | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index cb9886a4d418..32de2a6c859c 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -3,39 +3,47 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  pytestCheckHook,
+
+  # tests
   pytest-instafail,
   pytest-xdist,
+  pytestCheckHook,
+
+  # passthru
   gitUpdater,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "psutil";
   version = "7.2.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "giampaolo";
     repo = "psutil";
-    tag = "release-${version}";
+    tag = "release-${finalAttrs.version}";
     hash = "sha256-plBv24QgNzmVMV2lFxCbNwHKtd620thJayWdjs4estw=";
   };
 
-  postPatch = ''
+  postPatch =
     # stick to the old SDK name for now
     # https://developer.apple.com/documentation/iokit/kiomasterportdefault/
     # https://developer.apple.com/documentation/iokit/kiomainportdefault/
-    substituteInPlace psutil/arch/osx/cpu.c \
-      --replace-fail kIOMainPortDefault kIOMasterPortDefault
-  '';
+    ''
+      substituteInPlace psutil/arch/osx/cpu.c \
+        --replace-fail kIOMainPortDefault kIOMasterPortDefault
+    '';
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     pytest-instafail
     pytest-xdist
+    pytestCheckHook
   ];
 
   # Segfaults on darwin:
@@ -77,8 +85,8 @@ buildPythonPackage rec {
   meta = {
     description = "Process and system utilization information interface";
     homepage = "https://github.com/giampaolo/psutil";
-    changelog = "https://github.com/giampaolo/psutil/blob/${src.tag}/HISTORY.rst";
+    changelog = "https://github.com/giampaolo/psutil/blob/${finalAttrs.src.tag}/HISTORY.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
