From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyialarm: migrate to pyproject
Date: Mon, 03 Aug 2026 21:43:05 +0000
Message-ID: <548946.patch.767ba8b443d1@nixpkgs.nixlore.dev>
In-Reply-To: <548946@nixpkgs.nixlore.dev>
References: <548946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548946/commits/767ba8b443d18ecd2f3c9eace2fd3e5d79e895e9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyialarm/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyialarm/default.nix b/pkgs/development/python-modules/pyialarm/default.nix
index 17eb2dcaa258..b0843fc4bcda 100644
--- a/pkgs/development/python-modules/pyialarm/default.nix
+++ b/pkgs/development/python-modules/pyialarm/default.nix
@@ -4,12 +4,14 @@
   dicttoxml2,
   fetchFromGitHub,
   xmltodict,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyialarm";
   version = "2.2.0";
-  format = "setuptools";
+
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RyuzakiKK";
@@ -18,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-rOdeYewjoFVbHdNPHN6ZC2g6X5yr84/JFE6tGSDIoRU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     dicttoxml2
     xmltodict
   ];
