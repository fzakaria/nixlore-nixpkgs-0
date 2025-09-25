From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/piper: remove piper package option
Date: Thu, 25 Sep 2025 20:26:41 +0000
Message-ID: <446149.patch.0b6585086d95@nixpkgs.nixlore.dev>
In-Reply-To: <446149@nixpkgs.nixlore.dev>
References: <446149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446149/commits/0b6585086d9578116bb9ce75f7f7998898a266fc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not customizable via the wyoming-piper cli anymore.
---
 nixos/modules/services/home-automation/wyoming/piper.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index 22f50f784f1b..39add1192c05 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -42,8 +42,6 @@ in
             options = {
               enable = mkEnableOption "Wyoming Piper server";
 
-              piper = mkPackageOption pkgs "piper-tts" { };
-
               voice = mkOption {
                 type = str;
                 example = "en-us-ryan-medium";
@@ -159,8 +157,6 @@ in
                 "/var/lib/wyoming/piper"
                 "--uri"
                 options.uri
-                "--piper"
-                (lib.getExe options.piper)
                 "--voice"
                 options.voice
                 "--speaker"
