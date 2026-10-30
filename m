From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fluxcd: switch from rec to finalAttrs
Date: Fri, 30 Oct 2026 18:44:01 +0000
Message-ID: <581077.patch.4e8b5657873e@nixpkgs.nixlore.dev>
In-Reply-To: <581077@nixpkgs.nixlore.dev>
References: <581077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581077/commits/4e8b5657873e1b01a2fbc34ea1a1243bc733fb9e
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 74b4058f47b9..cebceb806e8c 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -22,14 +22,14 @@ let
   };
 in
 
-buildGo127Module rec {
+buildGo127Module (finalAttrs: {
   pname = "fluxcd";
   inherit vendorHash version;
 
   src = fetchFromGitHub {
     owner = "fluxcd";
     repo = "flux2";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = srcHash;
   };
 
@@ -45,7 +45,7 @@ buildGo127Module rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.VERSION=${version}"
+    "-X main.VERSION=${finalAttrs.version}"
   ];
 
   subPackages = [ "cmd/flux" ];
@@ -61,7 +61,7 @@ buildGo127Module rec {
 
   doInstallCheck = true;
   installCheckPhase = ''
-    $out/bin/flux --version | grep ${version} > /dev/null
+    $out/bin/flux --version | grep ${finalAttrs.version} > /dev/null
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -74,7 +74,7 @@ buildGo127Module rec {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    changelog = "https://github.com/fluxcd/flux2/releases/tag/v${version}";
+    changelog = "https://github.com/fluxcd/flux2/releases/tag/v${finalAttrs.version}";
     description = "Open and extensible continuous delivery solution for Kubernetes";
     downloadPage = "https://github.com/fluxcd/flux2/";
     longDescription = ''
@@ -93,4 +93,4 @@ buildGo127Module rec {
     ];
     mainProgram = "flux";
   };
-}
+})
