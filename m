From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octavePackages.dicom: Run autoconf to build the necessary C++
Date: Fri, 10 Apr 2026 15:50:23 +0000
Message-ID: <508660.patch.b34ad9eb377e@nixpkgs.nixlore.dev>
In-Reply-To: <508660@nixpkgs.nixlore.dev>
References: <508660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508660/commits/b34ad9eb377ed4b244035e8139aba0a87d843755
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/dicom/default.nix            | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/dicom/default.nix b/pkgs/development/octave-modules/dicom/default.nix
index c10995e0c0ea..7932c497c84e 100644
--- a/pkgs/development/octave-modules/dicom/default.nix
+++ b/pkgs/development/octave-modules/dicom/default.nix
@@ -3,6 +3,8 @@
   lib,
   fetchFromGitHub,
   gdcm,
+  autoreconfHook,
+  pkg-config,
   cmake,
   nix-update-script,
 }:
@@ -19,15 +21,26 @@ buildOctavePackage rec {
   };
 
   nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
     cmake
   ];
 
-  dontUseCmakeConfigure = true;
-
   propagatedBuildInputs = [
     gdcm
   ];
 
+  dontUseCmakeConfigure = true;
+
+  preAutoreconf = ''
+    pushd src
+    # Removed these so autoreconf actually fires for our environment.
+    rm config.*
+  '';
+  postAutoreconf = ''
+    popd
+  '';
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
 
   meta = {
