From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garmin-grafana: add pyprojectVersionPatchHook
Date: Sat, 01 Aug 2026 21:05:11 +0000
Message-ID: <548212.patch.a6b663885c78@nixpkgs.nixlore.dev>
In-Reply-To: <548212@nixpkgs.nixlore.dev>
References: <548212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548212/commits/a6b663885c7883299516293db5a62e752054f0cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garmin-grafana/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ga/garmin-grafana/package.nix b/pkgs/by-name/ga/garmin-grafana/package.nix
index 376c8584fd3c..f838cd51c626 100644
--- a/pkgs/by-name/ga/garmin-grafana/package.nix
+++ b/pkgs/by-name/ga/garmin-grafana/package.nix
@@ -1,12 +1,12 @@
 {
+  lib,
   fetchFromGitHub,
   python3Packages,
-  lib,
 }:
+
 python3Packages.buildPythonPackage rec {
   pname = "garmin-grafana";
   version = "0.5.0";
-
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -16,9 +16,9 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-NrT4erpdWwqFBUumQdd5GqpmhIayszzkPd8fUgDRwXY=";
   };
 
-  build-system = with python3Packages; [
-    setuptools
-  ];
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = with python3Packages; [ pyprojectVersionPatchHook ];
 
   dependencies = with python3Packages; [
     fitparse
