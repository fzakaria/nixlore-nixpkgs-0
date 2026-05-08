From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snyk: remove nodejs version pin
Date: Fri, 08 May 2026 14:16:24 +0000
Message-ID: <518072.patch.e8ede596c884@nixpkgs.nixlore.dev>
In-Reply-To: <518072@nixpkgs.nixlore.dev>
References: <518072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518072/commits/e8ede596c884f504d94996f2e9dcf514372969e8
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #515284.

I did not update the package because of build errors. We should wait on upstream to update their dependencies. It may also be needed to pin nodejs again after upstream update.
---
 pkgs/by-name/sn/snyk/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index 0f7125798c45..191095e39362 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   testers,
   snyk,
-  nodejs_20,
 }:
 
 let
@@ -33,8 +32,6 @@ buildNpmPackage {
     find -L $out -type l -print -delete
   '';
 
-  nodejs = nodejs_20;
-
   npmBuildScript = "build:prod";
 
   passthru.tests.version = testers.testVersion {
