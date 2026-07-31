From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.grequests: migrate to pyproject
Date: Fri, 31 Jul 2026 13:55:59 +0000
Message-ID: <547764.patch.8bf62eaa0305@nixpkgs.nixlore.dev>
In-Reply-To: <547764@nixpkgs.nixlore.dev>
References: <547764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547764/commits/8bf62eaa03051ede8c5b2285e43e3932c96399b9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grequests/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grequests/default.nix b/pkgs/development/python-modules/grequests/default.nix
index fec18abcc207..74a2703e9820 100644
--- a/pkgs/development/python-modules/grequests/default.nix
+++ b/pkgs/development/python-modules/grequests/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   requests,
   gevent,
 }:
@@ -9,17 +10,19 @@
 buildPythonPackage rec {
   pname = "grequests";
   version = "0.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-XDPxQmjfW4+hEH2FN4Fb5v67rW7FYFJNakBLd3jPa6Y=";
   };
 
+  build-system = [ setuptools ];
+
   # No tests in archive
   doCheck = false;
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     gevent
   ];
