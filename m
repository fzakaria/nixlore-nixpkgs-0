From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.android-backup: use pytestCheckHook
Date: Mon, 20 Jul 2026 18:25:30 +0000
Message-ID: <543930.patch.825561a0dc05@nixpkgs.nixlore.dev>
In-Reply-To: <543930@nixpkgs.nixlore.dev>
References: <543930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543930/commits/825561a0dc053bde6e34604400b26fb25a26eb52
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/android-backup/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/android-backup/default.nix b/pkgs/development/python-modules/android-backup/default.nix
index 12e4ea6cccad..71d601d0b77f 100644
--- a/pkgs/development/python-modules/android-backup/default.nix
+++ b/pkgs/development/python-modules/android-backup/default.nix
@@ -5,6 +5,7 @@
   pycrypto,
   python,
   setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -23,9 +24,9 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ pycrypto ];
 
-  checkPhase = ''
-    ${python.interpreter} -m android_backup.tests
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "android_backup/tests/__main__.py" ];
 
   pythonImportsCheck = [ "android_backup" ];
 
