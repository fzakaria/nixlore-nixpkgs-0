From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.argos-translate-files: modernize, fix missing deps
Date: Tue, 26 Aug 2025 00:18:59 +0000
Message-ID: <436952.patch.fbfcacf42af6@nixpkgs.nixlore.dev>
In-Reply-To: <436952@nixpkgs.nixlore.dev>
References: <436952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436952/commits/fbfcacf42af64042b2eb76f794a0f04263e0bbbb
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../argos-translate-files/default.nix         | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/argos-translate-files/default.nix b/pkgs/development/python-modules/argos-translate-files/default.nix
index 933238b68cba..c0917a76e03c 100644
--- a/pkgs/development/python-modules/argos-translate-files/default.nix
+++ b/pkgs/development/python-modules/argos-translate-files/default.nix
@@ -2,37 +2,44 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  writableTmpDirAsHomeHook,
+  setuptools,
   lxml,
+  pymupdf,
+  pysrt,
   translatehtml,
 }:
 
 buildPythonPackage rec {
   pname = "argos-translate-files";
   version = "1.4.0";
-
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-vKnPL0xgyJ1vYtB2AgnKv4BqigSiFYmIm5HBq4hQ7nI=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     lxml
+    pymupdf
+    pysrt
     translatehtml
   ];
 
+  nativeCheckInputs = [
+    # pythonImportsCheck needs a home dir for argostranslatefiles
+    writableTmpDirAsHomeHook
+  ];
+
   postPatch = ''
     ln -s */requires.txt requirements.txt
   '';
 
-  # required for import check to work (argostranslate)
-  env.HOME = "/tmp";
-
   pythonImportsCheck = [ "argostranslatefiles" ];
 
-  doCheck = false; # no tests
-
   meta = with lib; {
     description = "Translate files using Argos Translate";
     homepage = "https://www.argosopentech.com";
