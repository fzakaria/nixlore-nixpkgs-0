From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-appraise: adopt modern best practices
Date: Sat, 17 Jan 2026 08:40:11 +0000
Message-ID: <480956.patch.7af629fdd425@nixpkgs.nixlore.dev>
In-Reply-To: <480956@nixpkgs.nixlore.dev>
References: <480956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480956/commits/7af629fdd425d3a29e17b4a3c25909029f8233c0
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs pattern
- Replace sha256 with hash
- Add nix-update-script for easier updates
- Add changelog URL to meta
---
 pkgs/by-name/gi/git-appraise/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-appraise/package.nix b/pkgs/by-name/gi/git-appraise/package.nix
index e67cfb39ad6f..4c7c19366df4 100644
--- a/pkgs/by-name/gi/git-appraise/package.nix
+++ b/pkgs/by-name/gi/git-appraise/package.nix
@@ -2,9 +2,10 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "git-appraise";
   version = "unstable-2022-04-13";
 
@@ -12,7 +13,7 @@ buildGoModule {
     owner = "google";
     repo = "git-appraise";
     rev = "99aeb0e71544d3e1952e208c339b1aec70968cf3";
-    sha256 = "sha256-TteTI8yGP2sckoJ5xuBB5S8xzm1upXmZPlcDLvXZrpc=";
+    hash = "sha256-TteTI8yGP2sckoJ5xuBB5S8xzm1upXmZPlcDLvXZrpc=";
   };
 
   vendorHash = "sha256-Lzq4qpDAUjKFA2T685eW9NCfzEhDsn5UR1A1cIaZadE=";
@@ -22,11 +23,17 @@ buildGoModule {
     "-w"
   ];
 
+  # git-appraise doesn't support --version
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Distributed code review system for Git repos";
     homepage = "https://github.com/google/git-appraise";
+    changelog = "https://github.com/google/git-appraise/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ vdemeester ];
     mainProgram = "git-appraise";
   };
-}
+})
