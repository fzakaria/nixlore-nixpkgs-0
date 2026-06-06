From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.binaryornot: migrate to pyproject
Date: Sat, 06 Jun 2026 09:30:11 +0000
Message-ID: <528735.patch.77e2055849ee@nixpkgs.nixlore.dev>
In-Reply-To: <528735@nixpkgs.nixlore.dev>
References: <528735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528735/commits/77e2055849eefd66545ee315a6da12ce09d0f5e0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/binaryornot/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/binaryornot/default.nix b/pkgs/development/python-modules/binaryornot/default.nix
index 5cc150c6fa7f..be3650b7ccb4 100644
--- a/pkgs/development/python-modules/binaryornot/default.nix
+++ b/pkgs/development/python-modules/binaryornot/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   chardet,
   hypothesis,
 }:
@@ -9,20 +10,22 @@
 buildPythonPackage rec {
   pname = "binaryornot";
   version = "0.4.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "359501dfc9d40632edc9fac890e19542db1a287bbcfa58175b66658392018061";
   };
 
+  build-system = [ setuptools ];
+
   prePatch = ''
     # TypeError: binary() got an unexpected keyword argument 'average_size'
     substituteInPlace tests/test_check.py \
       --replace "average_size=512" ""
   '';
 
-  propagatedBuildInputs = [ chardet ];
+  dependencies = [ chardet ];
 
   nativeCheckInputs = [ hypothesis ];
 
