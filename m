From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.iammeter: 0.2.1 -> 0.3.0
Date: Fri, 30 Oct 2026 09:24:27 +0000
Message-ID: <580895.patch.56d9853f3141@nixpkgs.nixlore.dev>
In-Reply-To: <580895@nixpkgs.nixlore.dev>
References: <580895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580895/commits/56d9853f3141260107dad551c76a4b85001fde05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iammeter/default.nix       | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/iammeter/default.nix b/pkgs/development/python-modules/iammeter/default.nix
index 44d870c547fc..534d8a96ec8b 100644
--- a/pkgs/development/python-modules/iammeter/default.nix
+++ b/pkgs/development/python-modules/iammeter/default.nix
@@ -1,19 +1,33 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchPypi,
+  requests,
+  setuptools,
+  voluptuous,
 }:
 
 buildPythonPackage rec {
   pname = "iammeter";
-  version = "0.2.1";
-  format = "setuptools";
+  version = "0.3.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Q0o392Xf3cY5BkX4ic6pE3XKMSgek5cpW4TMqSh+Ew8=";
+    hash = "sha256-D6CIk0G5c8E7Fmiz/rb1blXh4Ryi3Ld6hF++14U1LyI=";
   };
 
+  pythonRelaxDeps = [ "aiohttp" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    requests
+    voluptuous
+  ];
+
   # Module has no tests
   doCheck = false;
 
