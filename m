From: "Peter Kaukov" <peter@kaukov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: XIVLauncher GameMode availability
Date: Wed, 24 Dec 2025 09:48:02 +0000
Message-ID: <473819.patch.657002babfac@nixpkgs.nixlore.dev>
In-Reply-To: <473819@nixpkgs.nixlore.dev>
References: <473819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473819/commits/657002babfac746e00ec8dc48370f0336e77f18e
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the error in the launcher saying gamemode is not available
when it's enabled via config.programs.gamemode.enable = true.
---
 pkgs/by-name/xi/xivlauncher/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index d8fe8dc10d29..5ed51630c8be 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   buildDotnetModule,
   fetchFromGitHub,
@@ -72,7 +73,7 @@ buildDotnetModule rec {
       let
         steam-run =
           (steam.override {
-            extraPkgs = pkgs: [ pkgs.libunwind ];
+            extraPkgs = pkgs: [ pkgs.libunwind ] ++ lib.optional config.programs.gamemode.enable pkgs.gamemode;
             extraProfile = ''
               unset TZ
             '';
