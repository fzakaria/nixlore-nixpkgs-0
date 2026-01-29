From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bearer: migrate to versionCheckHook
Date: Thu, 29 Jan 2026 18:28:45 +0000
Message-ID: <485102.patch.901b367f1f31@nixpkgs.nixlore.dev>
In-Reply-To: <485102@nixpkgs.nixlore.dev>
References: <485102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485102/commits/901b367f1f316f3ad838a030fb0a4cb932845629
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bearer/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/be/bearer/package.nix b/pkgs/by-name/be/bearer/package.nix
index 7d121627a6ff..9703e278b869 100644
--- a/pkgs/by-name/be/bearer/package.nix
+++ b/pkgs/by-name/be/bearer/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  bearer,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -21,18 +20,15 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/bearer" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   ldflags = [
     "-s"
     "-w"
     "-X=github.com/bearer/bearer/cmd/bearer/build.Version=${finalAttrs.version}"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = bearer;
-      command = "bearer version";
-    };
-  };
+  doInstallCheck = true;
 
   meta = {
     description = "Code security scanning tool (SAST) to discover, filter and prioritize security and privacy risks";
