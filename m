From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.easyprocess: migrate to pyproject
Date: Sun, 07 Jun 2026 16:09:26 +0000
Message-ID: <529181.patch.cc0e18cff040@nixpkgs.nixlore.dev>
In-Reply-To: <529181@nixpkgs.nixlore.dev>
References: <529181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529181/commits/cc0e18cff040f785cf74cc5e671b7198fdd180ba
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easyprocess/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/easyprocess/default.nix b/pkgs/development/python-modules/easyprocess/default.nix
index 30d28ae539d1..fd533a2bf978 100644
--- a/pkgs/development/python-modules/easyprocess/default.nix
+++ b/pkgs/development/python-modules/easyprocess/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage (finalAtrrs: {
   pname = "easyprocess";
   version = "1.1";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -17,6 +18,10 @@ buildPythonPackage (finalAtrrs: {
     hash = "sha256-iFiYMCpXqrlIlz6LXTKkIpOSufstmGqx1P/VkOW6kOw=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   # No tests
   doCheck = false;
 
