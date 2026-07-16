From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] piped: use nix-update-script
Date: Thu, 16 Jul 2026 15:22:47 +0000
Message-ID: <542621.patch.40d47072d410@nixpkgs.nixlore.dev>
In-Reply-To: <542621@nixpkgs.nixlore.dev>
References: <542621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542621/commits/40d47072d410b4a14ac055c525e9a049fdb17768
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater only rewrites src, so pnpmDeps.hash goes stale on
updates. nix-update-script also refreshes pnpmDeps.

Assisted-by: Grok (xAI)
---
 pkgs/by-name/pi/piped/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index 4891ae99b3ce..eb21c29f7fbe 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   fetchFromGitHub,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 let
   pnpm = pnpm_10;
@@ -42,7 +42,9 @@ buildNpmPackage rec {
     hash = "sha256-o5NKMMIVPkKiPx++ALcZ+3oN80DMQHPwQqGT4f4q5P8=";
   };
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     homepage = "https://github.com/TeamPiped/Piped";
