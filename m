From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kool: modernize
Date: Thu, 20 Aug 2026 03:48:24 +0000
Message-ID: <554576.patch.d39cc3131200@nixpkgs.nixlore.dev>
In-Reply-To: <554576@nixpkgs.nixlore.dev>
References: <554576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554576/commits/d39cc31312006ac9d39472c98f82b86aaadce06d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ko/kool/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ko/kool/package.nix b/pkgs/by-name/ko/kool/package.nix
index 596e1d743421..5f27659a2d67 100644
--- a/pkgs/by-name/ko/kool/package.nix
+++ b/pkgs/by-name/ko/kool/package.nix
@@ -2,18 +2,20 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  kool,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "kool";
   version = "3.6.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "kool-dev";
     repo = "kool";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-81UhlEAk8ZNC/G6tV2g8+VZVVrLJVV6Dji2pjmWIYb8=";
   };
 
@@ -21,15 +23,15 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X=kool-dev/kool/commands.version=${finalAttrs.version}"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = kool;
-    };
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
 
   meta = {
     description = "From local development to the cloud: development workflow made easy";
