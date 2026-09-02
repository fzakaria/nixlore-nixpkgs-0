From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osc: 1.27.2 -> 1.27.3, modernize
Date: Wed, 02 Sep 2026 15:33:15 +0000
Message-ID: <559188.patch.3a15e87bcad3@nixpkgs.nixlore.dev>
In-Reply-To: <559188@nixpkgs.nixlore.dev>
References: <559188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559188/commits/3a15e87bcad3c6186cb61bfd0f088aa87b38b479
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch from `format = "setuptools"` to `pyproject = true`
- Replace `propagatedBuildInputs` with `dependencies`
- Replace `buildInputs` with `nativeBuildInputs` and add `build-system`
- Use `tag` instead of `rev` in fetchFromGitHub
- Fix `preCheck`: replace broken `$TOP` with `$TMPDIR`
- Fix license: `gpl2` -> `gpl2Plus` (upstream is GPL-2.0-or-later)

Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
---
 .../python-modules/osc/default.nix            | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/osc/default.nix b/pkgs/development/python-modules/osc/default.nix
index 53c7fd51c157..083e0a3e420f 100644
--- a/pkgs/development/python-modules/osc/default.nix
+++ b/pkgs/development/python-modules/osc/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   lib,
   rpm,
+  setuptools,
   urllib3,
   keyring,
   ruamel-yaml,
@@ -13,22 +14,24 @@
 
 buildPythonPackage rec {
   pname = "osc";
-  version = "1.27.2";
-  format = "setuptools";
+  version = "1.27.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "osc";
-    rev = version;
-    hash = "sha256-PwOJpjlIqOtLw79DK0KWb8ktAQ9vQVnSdf657jPVfLQ=";
+    tag = version;
+    hash = "sha256-We8SuDa2phvvu9IcsBWu/YBHPvlPy0Yka716KKcFwJ8=";
   };
 
-  buildInputs = [ bashInteractive ]; # needed for bash-completion helper
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ bashInteractive ]; # needed for bash-completion helper
   nativeCheckInputs = [
     rpm
     diffstat
   ];
-  propagatedBuildInputs = [
+  dependencies = [
     urllib3
     cryptography
     keyring
@@ -47,7 +50,7 @@ buildPythonPackage rec {
     EOF
   '';
 
-  preCheck = "HOME=$TOP/tmp";
+  preCheck = "HOME=$TMPDIR";
 
   meta = {
     homepage = "https://github.com/openSUSE/osc";
@@ -57,6 +60,6 @@ buildPythonPackage rec {
       peti
       saschagrunert
     ];
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
   };
 }
