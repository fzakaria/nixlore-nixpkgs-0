From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.atopile-easyeda2kicad: 0.9.6 -> 0.9.7
Date: Tue, 07 Oct 2025 17:43:28 +0000
Message-ID: <449581.patch.87b3eafdfd5b@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/87b3eafdfd5b6c8e6126a677243591a99de99a4e
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/atopile/easyeda2kicad.py/compare/v0.9.6...v0.9.7

Changelog: https://github.com/atopile/easyeda2kicad.py/releases/tag/v0.9.7
---
 .../atopile-easyeda2kicad/default.nix              | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
index d21d42382cfc..07c71a87ff39 100644
--- a/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
+++ b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
@@ -2,22 +2,27 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
   hatch-vcs,
+
+  # dependencies
+  httpx,
   pydantic,
-  requests,
+  truststore,
 }:
 
 buildPythonPackage rec {
   pname = "atopile-easyeda2kicad";
-  version = "0.9.6";
+  version = "0.9.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atopile";
     repo = "easyeda2kicad.py";
     tag = "v${version}";
-    hash = "sha256-0d7lcs/aWSwxGBEIGkEcKc7SwBCqjBdoJIlCnLh8RFA=";
+    hash = "sha256-l5ecNNu9vu073aK85F+tOSodEHk2wso95RYXk9DyTFo=";
   };
 
   build-system = [
@@ -26,8 +31,9 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    httpx
     pydantic
-    requests
+    truststore
   ];
 
   pythonImportsCheck = [ "easyeda2kicad" ];
