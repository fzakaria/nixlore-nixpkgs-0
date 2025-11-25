From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angrr: 0.1.1 -> 0.1.3
Date: Tue, 25 Nov 2025 11:50:42 +0000
Message-ID: <446006.rc2559706197@nixpkgs.nixlore.dev>
In-Reply-To: <446006.rc2559535416@nixpkgs.nixlore.dev>
References: <446006@nixpkgs.nixlore.dev> <446006.rc2559535416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446006#discussion_r2559706197
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
> @@ -77,6 +78,23 @@ in
>          };
>        };
>      };
> +    programs.direnv.angrr = {
> +      enable = lib.mkEnableOption "angrr direnv integration" // {
> +        default = cfg.enable;

Sorry, I forgot this. Yes, `programs.direnv.enable` should be respected, so that we don't install useless shell scripts to `/etc/direnv/lib/angrr.sh` when `programs.direnv.enable = false`.

And I realized that the configuration is already wrapped in `lib.mkIf cfg.enable`, so the `default = cfg.enable` is almost useless here.

I think I can simply set `default = true`, and modify the condition in `config`. Only when all these three conditions are true, the angrr direnv script will be installed.
1. `services.angrr.enable = true`
2. `programs.direnv.enable = true`
3. `programs.direnv.angrr.enable = true`

git diff [beb4ff8](https://github.com/NixOS/nixpkgs/commit/beb4ff86fd6252cc2b6c74f8d5a41c4e7acc66fb)..[c45673a](https://github.com/NixOS/nixpkgs/commit/c45673a6235dbf9881b9c67f1d0a1ba044c91796)

```diff
diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
index cfa512482965..c2ed4348a02d 100644
--- a/nixos/modules/services/misc/angrr.nix
+++ b/nixos/modules/services/misc/angrr.nix
@@ -80,10 +80,7 @@ in
     };
     programs.direnv.angrr = {
       enable = lib.mkEnableOption "angrr direnv integration" // {
-        default = cfg.enable;
-        defaultText = lib.literalExpression ''
-          config.services.angrr.enable
-        '';
+        default = true;
         example = false;
       };
       autoUse = lib.mkOption {
@@ -144,7 +141,7 @@ in
         };
       })
 
-      (lib.mkIf direnvCfg.enable {
+      (lib.mkIf (config.programs.direnv.enable && direnvCfg.enable) {
         environment.etc."direnv/lib/angrr.sh".source = "${cfg.package}/share/direnv/lib/angrr.sh";
         programs.direnv.direnvrcExtra = lib.mkIf direnvCfg.autoUse ''
           use angrr

```
