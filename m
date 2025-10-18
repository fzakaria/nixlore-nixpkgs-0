From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regrippy: 2.0.1 -> 2.0.2
Date: Sat, 18 Oct 2025 05:53:48 +0000
Message-ID: <453131.patch.4b3ad141eb5f@nixpkgs.nixlore.dev>
In-Reply-To: <453131@nixpkgs.nixlore.dev>
References: <453131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453131/commits/4b3ad141eb5ffd8959ce140f3810bd4b693d7f2a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regrippy/package.nix | 29 ++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/re/regrippy/package.nix b/pkgs/by-name/re/regrippy/package.nix
index b19223c37059..dcb932a1a39f 100644
--- a/pkgs/by-name/re/regrippy/package.nix
+++ b/pkgs/by-name/re/regrippy/package.nix
@@ -1,30 +1,31 @@
 {
   lib,
-  python3,
-  fetchFromGitHub,
+  python3Packages,
+  fetchPypi,
 }:
 
-python3.pkgs.buildPythonApplication {
-  pname = "regippy";
-  version = "2.0.1";
+let
+  pname = "regrippy";
+  version = "2.0.2";
+in
+python3Packages.buildPythonApplication {
+  inherit pname version;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "airbus-cert";
-    repo = "regrippy";
-    rev = "05c9db999853c47af1d15f92f1a34aa2441e8882";
-    hash = "sha256-gS7qVPlXwn6UXRXPN5ahPmQL3JpwmESUEi0KKAzOo+8=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-43Wh5iQE1ihD8aGxDmmwKDkPeMfySP0mdk0XhrVefyc=";
   };
 
   postInstall = ''
     mv $out/bin/regrip.py $out/bin/regrippy
   '';
 
-  build-system = [ python3.pkgs.setuptools ];
+  build-system = [ python3Packages.setuptools ];
 
-  dependencies = [
-    python3.pkgs.importlib-resources
-    python3.pkgs.python-registry
+  dependencies = with python3Packages; [
+    importlib-resources
+    python-registry
   ];
 
   meta = {
