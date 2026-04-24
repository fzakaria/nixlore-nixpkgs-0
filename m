From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "sillytavern: fix build by pinning nodejs to v22"
Date: Fri, 24 Apr 2026 14:19:56 +0000
Message-ID: <513097.patch.669aba2da10a@nixpkgs.nixlore.dev>
In-Reply-To: <513097@nixpkgs.nixlore.dev>
References: <513097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513097/commits/669aba2da10a950455ca87d464f70a9325359cb6
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e29bd3cd9a719f4904fc475c2d982b5677d5885f.
sillytavern now builds fine with nodejs_24.
---
 pkgs/by-name/si/sillytavern/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
index 37d9e809db22..b2ddfa6af0ff 100644
--- a/pkgs/by-name/si/sillytavern/package.nix
+++ b/pkgs/by-name/si/sillytavern/package.nix
@@ -1,7 +1,6 @@
 {
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_22,
   lib,
 }:
 buildNpmPackage (finalAttrs: {
@@ -18,9 +17,6 @@ buildNpmPackage (finalAttrs: {
 
   dontNpmBuild = true;
 
-  # https://github.com/NixOS/nixpkgs/issues/474535
-  nodejs = nodejs_22;
-
   # These dirs are not installed automatically.
   # And if they were not in place, the app would try to create them at runtime, which is of course impossible to achieve.
   postInstall = ''
