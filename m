From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] optnix: 0.2.0 -> 0.3.0
Date: Fri, 05 Sep 2025 23:21:49 +0000
Message-ID: <440540.patch.12c008ecbf70@nixpkgs.nixlore.dev>
In-Reply-To: <440540@nixpkgs.nixlore.dev>
References: <440540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440540/commits/12c008ecbf7058dbdb32477a708220dc7890f60a
X-GitHub-Login: Nuxssss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/water-sucks/optnix/compare/v0.2.0...v0.3.0
(cherry picked from commit 455ed05807baefe63435507a767496810fe46650)
---
 pkgs/by-name/op/optnix/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/optnix/package.nix b/pkgs/by-name/op/optnix/package.nix
index 81892cdd1b7f..7a629c3dbb9e 100644
--- a/pkgs/by-name/op/optnix/package.nix
+++ b/pkgs/by-name/op/optnix/package.nix
@@ -5,20 +5,24 @@
   buildGoModule,
   installShellFiles,
   nix-update-script,
+  scdoc,
 }:
 buildGoModule (finalAttrs: {
   pname = "optnix";
-  version = "0.2.0";
+  version = "0.3.0";
   src = fetchFromGitHub {
     owner = "water-sucks";
     repo = "optnix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CI0D70oP4usQXh39wm2z+s9QKQaaHFB6og3B/VHaAiY=";
+    hash = "sha256-kPCRCnjuKZd6RE5pkQJMYWpexnMyhUy9jrBFSztkiLM=";
   };
 
-  vendorHash = "sha256-/rV21mX6VrJj39M6dBw4ubp6+O47hxeLn0ZcsG6Ujno=";
+  vendorHash = "sha256-g/H91PiHWSRRQOkaobw2wAYX/07DFxWTCTlKzf7BT1Y=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    scdoc
+  ];
 
   env = {
     CGO_ENABLED = 0;
@@ -27,7 +31,7 @@ buildGoModule (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-    make all
+    make all man
     runHook postBuild
   '';
 
@@ -36,6 +40,9 @@ buildGoModule (finalAttrs: {
 
     install -Dm755 ./optnix -t $out/bin
 
+    install -Dm755 ./optnix.1 -t $out/share/man/man1
+    install -Dm755 ./optnix.toml.5 -t $out/share/man/man5
+
     runHook postInstall
   '';
 
