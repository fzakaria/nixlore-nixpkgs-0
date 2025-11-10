From: "birkb" <birk@batchworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Mon, 10 Nov 2025 19:30:14 +0000
Message-ID: <460442.patch.b44c475fe62a@nixpkgs.nixlore.dev>
In-Reply-To: <460442@nixpkgs.nixlore.dev>
References: <460442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460442/commits/b44c475fe62a38273c97db53ac9a3e400cf99ebe
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birk@batchworks.de>
---
 pkgs/by-name/mg/mgmt/package.nix | 43 +++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mg/mgmt/package.nix b/pkgs/by-name/mg/mgmt/package.nix
index 53eff1083ada..98ebf64f62fd 100644
--- a/pkgs/by-name/mg/mgmt/package.nix
+++ b/pkgs/by-name/mg/mgmt/package.nix
@@ -1,8 +1,9 @@
 {
   augeas,
   buildGoModule,
-  fetchFromGitHub,
+  git,
   gotools,
+  fetchFromGitHub,
   lib,
   libvirt,
   libxml2,
@@ -10,28 +11,43 @@
   pkg-config,
   ragel,
 }:
-buildGoModule rec {
+
+buildGoModule (final: {
   pname = "mgmt";
-  version = "unstable-2022-10-24";
+  version = "1.0.1";
+  hash = "sha256-uYDXqxNQCnMC3g435OFpylMVeO2zuhVn2kJVltd2zWU=";
+  vendorHash = "sha256-XZTDqN5nQqze41Y/jOhT3mFHXeR2oPjXpz7CJuPOi8k=";
 
   src = fetchFromGitHub {
     owner = "purpleidea";
     repo = "mgmt";
-    rev = "d8820fa1855668d9e0f7a7829d9dd0d122b2c5a9";
-    hash = "sha256-jurZvEtiaTjWeDkmCJDIFlTzR5EVglfoDxkFgOilo8s=";
+    tag = "${final.version}";
+    hash = "${final.hash}";
+    deepClone = true;
+    fetchSubmodules = true;
+    leaveDotGit = true;
+    postFetch = ''
+      git describe --match '[0-9]*\.[0-9]*\.[0-9]*' --tags --dirty --always > $out/COMMIT_SVERSION
+      git describe --match '[0-9]*\.[0-9]*\.[0-9]*' --tags --abbrev=0 > $out/COMMIT_VERSION
+      rm -rf .git
+    '';
   };
 
   # patching must be done in prebuild, so it is shared with goModules
   # see https://github.com/NixOS/nixpkgs/issues/208036
   preBuild = ''
     for file in `find -name Makefile -type f`; do
-      substituteInPlace $file --replace "/usr/bin/env " ""
+      substituteInPlace $file --replace-warn "/usr/bin/env " ""
     done
 
-    substituteInPlace lang/types/Makefile \
-      --replace "unset GOCACHE && " ""
-    patchShebangs misc/header.sh
-    make lang funcgen
+    for file in `find -name "*.sh" -type f`; do
+      patchShebangs $file
+    done
+
+    substituteInPlace Makefile --replace-fail "shell git describe --match '[0-9]*\.[0-9]*\.[0-9]*' --tags --dirty --always" "shell cat COMMIT_SVERSION"
+    substituteInPlace Makefile --replace-fail "shell git describe --match '[0-9]*\.[0-9]*\.[0-9]*' --tags --abbrev=0" "shell cat COMMIT_VERSION"
+
+    make funcgen lang resources
   '';
 
   buildInputs = [
@@ -41,6 +57,7 @@ buildGoModule rec {
   ];
 
   nativeBuildInputs = [
+    git
     gotools
     nex
     pkg-config
@@ -51,13 +68,11 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X main.program=mgmt"
-    "-X main.version=${version}"
+    "-X main.version=${final.version}"
   ];
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-Dtqy4TILN+7JXiHKHDdjzRTsT8jZYG5sPudxhd8znXY=";
-
   meta = with lib; {
     description = "Next generation distributed, event-driven, parallel config management";
     homepage = "https://mgmtconfig.com";
@@ -65,4 +80,4 @@ buildGoModule rec {
     maintainers = with maintainers; [ urandom ];
     mainProgram = "mgmt";
   };
-}
+})
