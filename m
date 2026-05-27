From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Wed, 27 May 2026 20:57:39 +0000
Message-ID: <524488.rc3313798478@nixpkgs.nixlore.dev>
In-Reply-To: <524488.rc3313457668@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev> <524488.rc3313457668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#discussion_r3313798478
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix

github being fucking broken again.

here is the patch I suggest :
```diff
diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 107c3c7f00e2..571a928f514e 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -81,12 +81,6 @@ in
               prevLibs ++ additionalLibs;
             extraPkgs = p: (cfg.extraPackages ++ lib.optionals (prev ? extraPkgs) (prev.extraPkgs p));
           }
-          // lib.optionalAttrs (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice) {
-            buildFHSEnv = pkgs.buildFHSEnv.override {
-              # use the setuid wrapped bubblewrap
-              bubblewrap = "${config.security.wrapperDir}/..";
-            };
-          }
         );
       description = ''
         The Steam package to use. Additional libraries are added from the system
```
