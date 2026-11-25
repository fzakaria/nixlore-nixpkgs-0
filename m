From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kool: 3.6.0 -> 3.9.0
Date: Wed, 25 Nov 2026 04:46:50 +0000
Message-ID: <592818.patch.c2e9ad9a0576@nixpkgs.nixlore.dev>
In-Reply-To: <592818@nixpkgs.nixlore.dev>
References: <592818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592818/commits/c2e9ad9a0576cf07f1434b6c5474bb56e7da2730
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ko/kool/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/kool/package.nix b/pkgs/by-name/ko/kool/package.nix
index 4bffb8871c56..12499f5b7964 100644
--- a/pkgs/by-name/ko/kool/package.nix
+++ b/pkgs/by-name/ko/kool/package.nix
@@ -2,13 +2,14 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "kool";
-  version = "3.6.0";
+  version = "3.9.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "kool-dev";
     repo = "kool";
     tag = finalAttrs.version;
-    hash = "sha256-81UhlEAk8ZNC/G6tV2g8+VZVVrLJVV6Dji2pjmWIYb8=";
+    hash = "sha256-YVwxJT97Roi1QaCJ2Kl6VfpxNasbqJ9FmWoY3PPq5aM=";
   };
 
-  vendorHash = "sha256-IqUkIf0uk4iUTedTO5xRzjmJwHS+p6apo4E0WEEU6cc=";
+  vendorHash = "sha256-tJxXtckglVk0U3UEBxk/g6mCtnPVcFf9/CkdLhn4bcI=";
 
   ldflags = [
     "-s"
@@ -33,11 +34,13 @@ buildGoModule (finalAttrs: {
   versionCheckKeepEnvironment = [ "HOME" ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "From local development to the cloud: development workflow made easy";
     mainProgram = "kool";
     homepage = "https://kool.dev";
-    changelog = "https://github.com/kool-dev/kool/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://github.com/kool-dev/kool/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kamadorueda ];
   };
