From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] easyrpg-player, gnucash: drop redundant enableParallelChecking
Date: Sat, 21 Nov 2026 19:12:13 +0000
Message-ID: <591426.patch.7f65634e387c@nixpkgs.nixlore.dev>
In-Reply-To: <591426@nixpkgs.nixlore.dev>
References: <591426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591426/commits/7f65634e387c970cd28b70b0b33738fa85ffd4ce
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both build in parallel, so the cmake setup hook now enables parallel
checking for them.
---
 pkgs/by-name/ea/easyrpg-player/package.nix | 1 -
 pkgs/by-name/gn/gnucash/package.nix        | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index f55b744413fe..8388b3f5d33d 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -97,7 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  enableParallelChecking = true;
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script { attrPath = "liblcf"; })
diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 69f15c28097f..20975ae7ce1d 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -122,7 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   doCheck = true;
-  enableParallelChecking = true;
   checkTarget = "check";
 
   passthru = {
