From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] octavePackages.geometry: fix build of octave environment by adding top-level gsl library
Date: Mon, 02 Mar 2026 21:57:11 +0000
Message-ID: <495985.patch.0157e9e146aa@nixpkgs.nixlore.dev>
In-Reply-To: <495985@nixpkgs.nixlore.dev>
References: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985/commits/0157e9e146aae160a15848996b887bb742e05073
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/geometry/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/octave-modules/geometry/default.nix b/pkgs/development/octave-modules/geometry/default.nix
index 316b55e2f529..8e48c4500da6 100644
--- a/pkgs/development/octave-modules/geometry/default.nix
+++ b/pkgs/development/octave-modules/geometry/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   matgeom,
+  gsl,
 }:
 
 buildOctavePackage rec {
@@ -18,6 +19,10 @@ buildOctavePackage rec {
     matgeom
   ];
 
+  buildInputs = [
+    gsl
+  ];
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/geometry/";
     license = with lib.licenses; [
