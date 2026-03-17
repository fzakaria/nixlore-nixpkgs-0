From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyspnego: migrate to finalAttrs
Date: Tue, 17 Mar 2026 18:52:20 +0000
Message-ID: <500797.patch.faa7ddffcc6e@nixpkgs.nixlore.dev>
In-Reply-To: <500797@nixpkgs.nixlore.dev>
References: <500797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500797/commits/faa7ddffcc6eca7f76d6251a21b60773fc626685
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyspnego/default.nix       | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
index 16d645fe30b0..83b48c6bc7d3 100644
--- a/pkgs/development/python-modules/pyspnego/default.nix
+++ b/pkgs/development/python-modules/pyspnego/default.nix
@@ -3,16 +3,16 @@
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
+  glibcLocales,
   gssapi,
   krb5,
-  ruamel-yaml,
   pytest-mock,
   pytestCheckHook,
+  ruamel-yaml,
   setuptools,
-  glibcLocales,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyspnego";
   version = "0.12.1";
   pyproject = true;
@@ -20,13 +20,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "pyspnego";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nO+WNpgPAunBSFbrCRb/W511z0nXUIK7XT/SisTk2+0=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ cryptography ];
+  dependencies = [ cryptography ];
 
   optional-dependencies = {
     kerberos = [
@@ -47,11 +47,11 @@ buildPythonPackage rec {
   env.LC_ALL = "en_US.UTF-8";
 
   meta = {
-    changelog = "https://github.com/jborean93/pyspnego/blob/${src.tag}/CHANGELOG.md";
     description = "Python SPNEGO authentication library";
-    mainProgram = "pyspnego-parse";
     homepage = "https://github.com/jborean93/pyspnego";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/jborean93/pyspnego/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pyspnego-parse";
   };
-}
+})
