From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.plac: modernize
Date: Mon, 24 Aug 2026 09:34:57 +0000
Message-ID: <556004.patch.b9be16a68fea@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/b9be16a68feaccb211049913a31e70c471bf58be
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plac/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plac/default.nix b/pkgs/development/python-modules/plac/default.nix
index 37825a4ed7f9..15320b5c4bb2 100644
--- a/pkgs/development/python-modules/plac/default.nix
+++ b/pkgs/development/python-modules/plac/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   python,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "plac";
   version = "1.4.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ialbert";
@@ -17,6 +18,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-5bYQaZwojGSsfVvF4gkYczpUF77IdptFq1wG2vA4km4=";
   };
 
+  build-system = [ setuptools ];
+
   # tests are broken, see https://github.com/ialbert/plac/issues/74
   doCheck = false;
 
@@ -32,9 +35,9 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Parsing the Command Line the Easy Way";
-    mainProgram = "plac_runner.py";
     homepage = "https://github.com/micheles/plac";
     license = lib.licenses.bsdOriginal;
     maintainers = [ ];
+    mainProgram = "plac_runner.py";
   };
 })
