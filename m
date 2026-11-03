From: "dtki7" <dtki7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: 6.15.14+250924 -> 7.7.0+261020
Date: Tue, 03 Nov 2026 15:55:00 +0000
Message-ID: <579315.c6608607732@nixpkgs.nixlore.dev>
In-Reply-To: <579315@nixpkgs.nixlore.dev>
References: <579315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579315#issuecomment-6608607732
X-GitHub-Login: dtki7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since LimeSurvey seems to be working with [php 8.5](https://github.com/LimeSurvey/LimeSurvey/blob/master/.github/workflows/main.yml) nowadays, I would've suggested also changing this here:

```diff
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 926c44894..196e244cf 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -28,7 +28,7 @@ let
   fpm = config.services.phpfpm.pools.limesurvey;
 
   # https://github.com/LimeSurvey/LimeSurvey/blob/master/.github/workflows/main.yml
-  php = pkgs.php83;
+  php = pkgs.php85;
 
   user = "limesurvey";
   group = config.services.${cfg.webserver}.group;
```
