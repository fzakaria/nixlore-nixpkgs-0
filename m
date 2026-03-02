From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] octavePackages.dicom: 0.6.1 -> 0.7.1
Date: Mon, 02 Mar 2026 21:57:01 +0000
Message-ID: <495985.patch.30497aa3788b@nixpkgs.nixlore.dev>
In-Reply-To: <495985@nixpkgs.nixlore.dev>
References: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985/commits/30497aa3788b435ad9eb0b9f978727113e2a95b1
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/dicom/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/octave-modules/dicom/default.nix b/pkgs/development/octave-modules/dicom/default.nix
index 8f77d7e7650e..f40e2fe36abb 100644
--- a/pkgs/development/octave-modules/dicom/default.nix
+++ b/pkgs/development/octave-modules/dicom/default.nix
@@ -1,18 +1,21 @@
 {
   buildOctavePackage,
   lib,
-  fetchurl,
+  fetchFromGitHub,
   gdcm,
   cmake,
+  nix-update-script,
 }:
 
 buildOctavePackage rec {
   pname = "dicom";
-  version = "0.6.1";
+  version = "0.7.1";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-erUZudOknymgGprqUhCaSvN/WlmWZ1qgH8HDYrNOg2I=";
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-dicom";
+    tag = "release-${version}";
+    sha256 = "sha256-NNdcnIeHXDRmZZp0WvwGtfMJ4BSR6+aK6FVS0BG51U8=";
   };
 
   nativeBuildInputs = [
@@ -25,6 +28,8 @@ buildOctavePackage rec {
     gdcm
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/dicom/";
     license = lib.licenses.gpl3Plus;
