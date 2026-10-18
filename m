From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unityhub: finalAttrs
Date: Sun, 18 Oct 2026 03:44:03 +0000
Message-ID: <575480.patch.0166594b4739@nixpkgs.nixlore.dev>
In-Reply-To: <575480@nixpkgs.nixlore.dev>
References: <575480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575480/commits/0166594b4739ffbf995ab0ad067346e475049cb6
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index de1432867232..a20660a3d0d1 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -9,12 +9,12 @@
   extraLibs ? pkgs: [ ],
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "unityhub";
   version = "3.22.5";
 
   src = fetchurl {
-    url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/UnityHubSetup-${version}-amd64.deb";
+    url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/UnityHubSetup-${finalAttrs.version}-amd64.deb";
     hash = "sha256-+/cR+388r/EBXFB8HrX3HRx5YGUilC8h5xYxRlUyHUM=";
   };
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   fhsEnv = buildFHSEnv {
     pname = "unityhub-fhs-env";
-    inherit version;
+    inherit (finalAttrs) version;
     runScript = "";
 
     targetPkgs =
@@ -131,7 +131,7 @@ stdenv.mkDerivation rec {
 
     # `/opt/unityhub/unityhub` is a shell wrapper that runs `/opt/unityhub/unityhub-bin`
     # which we don't need and overwrite with our own wrapper that uses the fhs env.
-    makeWrapper ${fhsEnv}/bin/unityhub-fhs-env $out/opt/unityhub/unityhub \
+    makeWrapper ${finalAttrs.fhsEnv}/bin/unityhub-fhs-env $out/opt/unityhub/unityhub \
       --add-flags $out/opt/unityhub/unityhub-bin \
       --argv0 unityhub
 
@@ -152,10 +152,10 @@ stdenv.mkDerivation rec {
     description = "Official Unity3D app to download and manage Unity Projects and installations";
     homepage = "https://unity.com/";
     downloadPage = "https://unity.com/unity-hub";
-    changelog = "https://unity.com/unity-hub/release-notes#${version}";
+    changelog = "https://unity.com/unity-hub/release-notes#${finalAttrs.version}";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ huantian ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
