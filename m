From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.atopile-easyeda2kicad: 0.9.6 -> 0.9.7
Date: Thu, 21 Aug 2025 21:24:00 +0000
Message-ID: <435668.patch.1207884e2311@nixpkgs.nixlore.dev>
In-Reply-To: <435668@nixpkgs.nixlore.dev>
References: <435668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435668/commits/1207884e2311be3d726967841cfeeb125a21a654
X-GitHub-Login: Sigmanificient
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
