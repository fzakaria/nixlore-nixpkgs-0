From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaegi: unbreak on darwin
Date: Wed, 02 Dec 2026 16:13:24 +0000
Message-ID: <596692.patch.d6d3cf69d343@nixpkgs.nixlore.dev>
In-Reply-To: <596692@nixpkgs.nixlore.dev>
References: <596692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596692/commits/d6d3cf69d343c6effdfe0ae33bc01fab7a6ca6a2
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/ya/yaegi/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaegi/package.nix b/pkgs/by-name/ya/yaegi/package.nix
index b6f39a3f2c54..cfebbfd747b3 100644
--- a/pkgs/by-name/ya/yaegi/package.nix
+++ b/pkgs/by-name/ya/yaegi/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildGoModule,
   fetchFromGitHub,
@@ -30,6 +29,11 @@ buildGoModule (finalAttrs: {
     "-X=main.version=${finalAttrs.version}"
   ];
 
+  # Increase TestYaegiCmdCancel startup wait so the -race binary registers SIGINT in time
+  preCheck = ''
+    export CI=true
+  '';
+
   passthru.tests = {
     version = testers.testVersion {
       package = yaegi;
@@ -44,7 +48,5 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/traefik/yaegi/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.asl20;
     maintainers = [ ];
-    # The last successful Darwin Hydra build was in 2023
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
