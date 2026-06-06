From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bcdoc: migrate to pyproject
Date: Sat, 06 Jun 2026 08:39:45 +0000
Message-ID: <528713.patch.28a3d556e68f@nixpkgs.nixlore.dev>
In-Reply-To: <528713@nixpkgs.nixlore.dev>
References: <528713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528713/commits/28a3d556e68fbba07c91a8c7ae1e3ca0278db2f5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcdoc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bcdoc/default.nix b/pkgs/development/python-modules/bcdoc/default.nix
index e83bc2eb946c..2902dc77cf38 100644
--- a/pkgs/development/python-modules/bcdoc/default.nix
+++ b/pkgs/development/python-modules/bcdoc/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   docutils,
   six,
 }:
@@ -9,13 +10,15 @@
 buildPythonPackage rec {
   pname = "bcdoc";
   version = "0.16.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "f568c182e06883becf7196f227052435cffd45604700c82362ca77d3427b6202";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [
     docutils
     six
