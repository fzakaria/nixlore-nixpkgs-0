From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyskyqremote: migrate to pyproject
Date: Sat, 18 Jul 2026 21:59:59 +0000
Message-ID: <543339.patch.523ee6cd697c@nixpkgs.nixlore.dev>
In-Reply-To: <543339@nixpkgs.nixlore.dev>
References: <543339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543339/commits/523ee6cd697c854bd7854f7cf3fef444f2c7cff7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyskyqremote/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyskyqremote/default.nix b/pkgs/development/python-modules/pyskyqremote/default.nix
index d62a7a76fd78..16d4e3cf1423 100644
--- a/pkgs/development/python-modules/pyskyqremote/default.nix
+++ b/pkgs/development/python-modules/pyskyqremote/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   requests,
+  setuptools,
   websocket-client,
   xmltodict,
 }:
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "pyskyqremote";
   version = "0.3.26";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RogerSelwyn";
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-aMgUwgKHgR+NQvRxiUV7GaXehjDIlJJJHwSmHDmzK08=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     websocket-client
     xmltodict
