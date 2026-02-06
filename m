From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/68] buildpack: refactor
Date: Fri, 06 Feb 2026 21:29:41 +0000
Message-ID: <487760.patch.78681392fd17@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/78681392fd171e5857e2a10b994d8e921b9f40c0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/bu/buildpack/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bu/buildpack/package.nix b/pkgs/by-name/bu/buildpack/package.nix
index ead0880b2857..b1dc9f933c8d 100644
--- a/pkgs/by-name/bu/buildpack/package.nix
+++ b/pkgs/by-name/bu/buildpack/package.nix
@@ -6,17 +6,14 @@
   installShellFiles,
 }:
 
-let
+buildGoModule (finalAttrs: {
   pname = "pack";
   version = "0.37.0";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "buildpacks";
     repo = "pack";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QCN0UvWa5u9XX5LvY3yD8Xz2s1XzZUg/WXnAfWwZnY0=";
   };
 
@@ -29,7 +26,7 @@ buildGoModule {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/buildpacks/pack.Version=${version}"
+    "-X github.com/buildpacks/pack.Version=${finalAttrs.version}"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -41,10 +38,10 @@ buildGoModule {
 
   meta = {
     homepage = "https://buildpacks.io/";
-    changelog = "https://github.com/buildpacks/pack/releases/tag/v${version}";
+    changelog = "https://github.com/buildpacks/pack/releases/tag/v${finalAttrs.version}";
     description = "CLI for building apps using Cloud Native Buildpacks";
     mainProgram = "pack";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ momeemt ];
   };
-}
+})
