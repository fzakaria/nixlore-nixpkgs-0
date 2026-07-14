From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.json-home-client: broken with setuptools 82
Date: Tue, 14 Jul 2026 15:39:58 +0000
Message-ID: <541843.patch.f4a8de6d8fa8@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/f4a8de6d8fa8cbfb00218b5323b6b178ec70fdc7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-home-client/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/json-home-client/default.nix b/pkgs/development/python-modules/json-home-client/default.nix
index 828c18e1f5a0..849b2a0398b1 100644
--- a/pkgs/development/python-modules/json-home-client/default.nix
+++ b/pkgs/development/python-modules/json-home-client/default.nix
@@ -5,12 +5,13 @@
   # build inputs
   typing-extensions,
   uri-template,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "json-home-client";
   version = "1.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plinss";
@@ -23,7 +24,9 @@ buildPythonPackage rec {
     sed -i -e 's/0.0.0/${version}/' setup.py
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependenceis = [
     typing-extensions
     uri-template
   ];
@@ -31,6 +34,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "json_home_client" ];
 
   meta = {
+    broken = lib.versionAtLeast setuptools.version "82";
     description = "Client class for calling http+json APIs in Python";
     homepage = "https://github.com/plinss/json_home_client";
     license = lib.licenses.mit;
