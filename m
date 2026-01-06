From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androguard: 4.1.3 -> 4.1.4
Date: Tue, 06 Jan 2026 17:20:41 +0000
Message-ID: <477498.patch.5c34d01daade@nixpkgs.nixlore.dev>
In-Reply-To: <477498@nixpkgs.nixlore.dev>
References: <477498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477498/commits/5c34d01daade373f355960550967df18a25ae7fb
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matplotlib and frida is optional now
---
 .../development/python-modules/androguard/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
index 29b1913e45e2..ab68af47ade0 100644
--- a/pkgs/development/python-modules/androguard/default.nix
+++ b/pkgs/development/python-modules/androguard/default.nix
@@ -27,6 +27,7 @@
   # This is usually used as a library, and it'd be a shame to force the GUI
   # libraries to the closure if GUI is not desired.
   withGui ? false,
+  withFrida ? false,
   # Deprecated in 24.11.
   doCheck ? true,
 }:
@@ -35,14 +36,14 @@ assert lib.warnIf (!doCheck) "python3Packages.androguard: doCheck is deprecated"
 
 buildPythonPackage rec {
   pname = "androguard";
-  version = "4.1.3";
+  version = "4.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "androguard";
     owner = "androguard";
     tag = "v${version}";
-    sha256 = "sha256-qz6x7UgYXal1DbQGzi4iKnSGEn873rKibKme/pF7tLk=";
+    sha256 = "sha256-WajRUquDEzs0NanOLpb0gxnreqM8Jm/SxI2LYEifWxg=";
   };
 
   build-system = [
@@ -58,11 +59,9 @@ buildPythonPackage rec {
     colorama
     cryptography
     dataset
-    frida-python
     ipython
     loguru
     lxml
-    matplotlib
     mutf8
     networkx
     oscrypto
@@ -71,7 +70,11 @@ buildPythonPackage rec {
     pyyaml
   ]
   ++ lib.optionals withGui [
+    matplotlib
     pyqt5
+  ]
+  ++ lib.optionals withFrida [
+    frida-python
   ];
 
   nativeCheckInputs = [
