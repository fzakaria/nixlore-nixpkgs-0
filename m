From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] mattermost: buildGoModule -> buildGo126Module
Date: Thu, 25 Jun 2026 11:08:02 +0000
Message-ID: <535248.patch.71ca19c33783@nixpkgs.nixlore.dev>
In-Reply-To: <535248@nixpkgs.nixlore.dev>
References: <535248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535248/commits/71ca19c33783b992a4ff57c4a874e4edff0a38d3
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Go version divergence with unstable
---
 pkgs/by-name/ma/mattermost/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 2d285b18ec7e..4e95ef8e3821 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -2,7 +2,7 @@
   lib,
   callPackage,
   stdenvNoCC,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   fetchpatch,
   buildNpmPackage,
@@ -82,7 +82,7 @@ let
         };
       finalPassthru =
         let
-          withoutTestsUnwrapped = buildGoModule (args // { passthru = finalPassthru; });
+          withoutTestsUnwrapped = buildGo126Module (args // { passthru = finalPassthru; });
           withTestsUnwrapped = callPackage ./tests.nix { mattermost = withoutTestsUnwrapped; };
         in
         lib.recursiveUpdate passthru rec {
