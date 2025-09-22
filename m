From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mission-planner: 1.3.82 -> 1.3.83
Date: Mon, 22 Sep 2025 03:31:35 +0000
Message-ID: <445131.patch.a7d96cf0a4a3@nixpkgs.nixlore.dev>
In-Reply-To: <445131@nixpkgs.nixlore.dev>
References: <445131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445131/commits/a7d96cf0a4a36b93a9dc621779b03d7ef04a177f
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove non-functional updater script

* update with correct `sourceProvenance`

Tested that Mission Planner opens and connects to a simulated drone.
---
 pkgs/by-name/mi/mission-planner/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mission-planner/package.nix b/pkgs/by-name/mi/mission-planner/package.nix
index ccf1af203c1a..793193e76b79 100644
--- a/pkgs/by-name/mi/mission-planner/package.nix
+++ b/pkgs/by-name/mi/mission-planner/package.nix
@@ -22,11 +22,11 @@ let
 in
 stdenv.mkDerivation rec {
   inherit pname;
-  version = "1.3.82";
+  version = "1.3.83";
 
   src = fetchurl {
     url = "https://firmware.ardupilot.org/Tools/MissionPlanner/MissionPlanner-${version}.zip";
-    sha256 = "sha256-554fFDxHMo4jV3yrPdGgDYQ6XeW+TWdVIIkGQIBdrCQ=";
+    sha256 = "sha256-/zaU96kDjK91ZUUEndeu9049DY/jWG6HqogQRXBN1vk=";
   };
 
   nativeBuildInputs = [
@@ -71,8 +71,6 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
-
   meta = with lib; {
     description = "ArduPilot ground station";
     mainProgram = "mission-planner";
@@ -82,6 +80,7 @@ stdenv.mkDerivation rec {
       Plane, Copter and Rover targets.
     '';
     homepage = "https://ardupilot.org/planner/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ wucke13 ];
     platforms = platforms.all;
