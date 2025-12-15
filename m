From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-dbusmock: 0.36.0 -> 0.37.2
Date: Mon, 15 Dec 2025 14:33:40 +0000
Message-ID: <471043.patch.8d6eca2c9087@nixpkgs.nixlore.dev>
In-Reply-To: <471043@nixpkgs.nixlore.dev>
References: <471043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471043/commits/8d6eca2c90870d6fa04178fd3be32082e8cc3ac7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-dbusmock/default.nix      | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index 6465fb7014ac..9c9f237843c9 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   runCommand,
 
   # build-system
@@ -32,24 +31,16 @@ let
 in
 buildPythonPackage rec {
   pname = "python-dbusmock";
-  version = "0.36.0";
+  version = "0.37.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "martinpitt";
     repo = "python-dbusmock";
     tag = version;
-    hash = "sha256-9YnMOQUuwAcrL0ZaQr7iGly9esZaSRIFThQRNUtSndo=";
+    hash = "sha256-Q149NcbpbIgXCd7WujALC9I9vAM/tZh+enTJh0d84Kg=";
   };
 
-  patches = lib.optionals doCheck [
-    (fetchpatch {
-      name = "networkmanager-1.54.2.patch";
-      url = "https://github.com/martinpitt/python-dbusmock/commit/1ce6196a687d324a55fbf1f74e0f66a4e83f7a15.patch";
-      hash = "sha256-Wo7AhmZu74cTHT9I36+NGGSU9dcFwmcDvtzgseTj/yA=";
-    })
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
