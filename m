From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.torpy: migrate to pyproject
Date: Fri, 31 Jul 2026 14:21:39 +0000
Message-ID: <547779.patch.9b138c9a008f@nixpkgs.nixlore.dev>
In-Reply-To: <547779@nixpkgs.nixlore.dev>
References: <547779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547779/commits/9b138c9a008f3b6ce63105b4f034450744a7bb83
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torpy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
index 57bdff800e93..f09428189f12 100644
--- a/pkgs/development/python-modules/torpy/default.nix
+++ b/pkgs/development/python-modules/torpy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   cryptography,
   pytestCheckHook,
   requests,
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "torpy";
   version = "1.1.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "torpyorg";
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-Ni7GcpkxzAMtP4wBOFsi4KnxK+nC0XCZR/2Z/eS/C+w=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     cryptography
     requests
   ];
