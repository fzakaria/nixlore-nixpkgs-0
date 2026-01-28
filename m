From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] natscli: migrate to finalAttrs
Date: Wed, 28 Jan 2026 16:51:26 +0000
Message-ID: <484783.patch.e9e4f7eb81a4@nixpkgs.nixlore.dev>
In-Reply-To: <484783@nixpkgs.nixlore.dev>
References: <484783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484783/commits/e9e4f7eb81a454e7548e07b15e7c8deae5df6846
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31e5061822d933de749e2a03f17420eae04b32ee)
---
 pkgs/by-name/na/natscli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/natscli/package.nix b/pkgs/by-name/na/natscli/package.nix
index b1afc4eab4ce..db237076fc25 100644
--- a/pkgs/by-name/na/natscli/package.nix
+++ b/pkgs/by-name/na/natscli/package.nix
@@ -5,14 +5,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "natscli";
   version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "natscli";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Y68AnYHud7tUVwd7+3/XmuQcyzFWVrh3UlKQ7uvsDxE=";
   };
 
@@ -24,7 +24,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=main.version=${version}"
+    "-X=main.version=${finalAttrs.version}"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -41,7 +41,7 @@ buildGoModule rec {
   meta = {
     description = "NATS Command Line Interface";
     homepage = "https://github.com/nats-io/natscli";
-    changelog = "https://github.com/nats-io/natscli/releases/tag/${src.tag}";
+    changelog = "https://github.com/nats-io/natscli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       bengsparks
@@ -49,4 +49,4 @@ buildGoModule rec {
     ];
     mainProgram = "nats";
   };
-}
+})
