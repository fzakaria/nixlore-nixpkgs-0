From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.digi-xbee: migrate to pyproject
Date: Sun, 09 Aug 2026 03:18:33 +0000
Message-ID: <550681.patch.31ec2bbd4eff@nixpkgs.nixlore.dev>
In-Reply-To: <550681@nixpkgs.nixlore.dev>
References: <550681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550681/commits/31ec2bbd4eff310589ee301df482bbbcbeeebec0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/digi-xbee/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/digi-xbee/default.nix b/pkgs/development/python-modules/digi-xbee/default.nix
index e128ab588b06..9e6b32cd1116 100644
--- a/pkgs/development/python-modules/digi-xbee/default.nix
+++ b/pkgs/development/python-modules/digi-xbee/default.nix
@@ -4,12 +4,13 @@
   pyserial,
   srp,
   lib,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "digi-xbee";
   version = "1.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "digi_xbee";
@@ -17,7 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-amUrhHIpeRHuShD0cxb2sbbRTpJQZ9/b8otsa1Bo+bI=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     pyserial
     srp
   ];
