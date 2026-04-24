From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "promptfoo: fix build with nodejs_24"
Date: Fri, 24 Apr 2026 14:19:55 +0000
Message-ID: <513097.patch.d7b8a637773a@nixpkgs.nixlore.dev>
In-Reply-To: <513097@nixpkgs.nixlore.dev>
References: <513097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513097/commits/d7b8a637773ad15ecfeca35cccf8325ab4f2a5dc
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 324aa4ea21ca6d3bcbb7a421ad6e9250e9c9fe64.
promptfoo now builds fine with nodejs_24.
---
 pkgs/by-name/pr/promptfoo/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix
index e59916cc03e5..d8e0ef7e37fa 100644
--- a/pkgs/by-name/pr/promptfoo/package.nix
+++ b/pkgs/by-name/pr/promptfoo/package.nix
@@ -1,6 +1,5 @@
 {
   buildNpmPackage,
-  nodejs_22,
   fetchFromGitHub,
   lib,
 }:
@@ -18,9 +17,6 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-mpe00J5iRwaH7hJIDP3fDuJSUOKk01COpOOvF1YJMyg=";
 
-  # https://github.com/NixOS/nixpkgs/issues/474535
-  nodejs = nodejs_22;
-
   # don't fetch playwright binary
   env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
 
