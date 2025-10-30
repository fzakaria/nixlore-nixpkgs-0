From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scion-bootstrapper: small improvements
Date: Thu, 30 Oct 2025 15:39:03 +0000
Message-ID: <457023.patch.1031f9a88513@nixpkgs.nixlore.dev>
In-Reply-To: <457023@nixpkgs.nixlore.dev>
References: <457023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457023/commits/1031f9a88513d7c0d62ed179af98f4e27a9d8ff9
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add update script
- Add NGI team
- Use finalAttrs
---
 pkgs/by-name/sc/scion-bootstrapper/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scion-bootstrapper/package.nix b/pkgs/by-name/sc/scion-bootstrapper/package.nix
index b73ecd744438..ab96b3757f3d 100644
--- a/pkgs/by-name/sc/scion-bootstrapper/package.nix
+++ b/pkgs/by-name/sc/scion-bootstrapper/package.nix
@@ -2,13 +2,14 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 
   # tests
   scion,
   openssl,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "scion-bootstrapper";
   version = "0.0.8-unstable-2024-11-28";
 
@@ -54,14 +55,17 @@ buildGoModule rec {
     mv $out/bin/bootstrapper $out/bin/scion-bootstrapper
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
     description = "Bootstrapper for SCION network configuration";
     homepage = "https://github.com/netsec-ethz/bootstrapper";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       matthewcroughan
       sarcasticadmin
     ];
+    teams = with lib.teams; [ ngi ];
     mainProgram = "scion-bootstrapper";
   };
-}
+})
