From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 18:05:02 +0000
Message-ID: <470575.c3765556644@nixpkgs.nixlore.dev>
In-Reply-To: <470575@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#issuecomment-3765556644
X-GitHub-Login: 20Finger-Squared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is set up this way because I wanted to create an overlay, so
that when a user installs it, their configuration takes precedence over the
default.

also how would you like me to commit these changes. Such as ammending the current commit or making new ones?

Thanks for all the suggestions — I’ll start working on them now.

On Sun, 18 Jan 2026 at 06:07, Maevi ***@***.***> wrote:

> ***@***.**** requested changes on this pull request.
>
> Very non-exhaustive first pass, this is a lot to review...
>
> You should also add yourself into the meta.maintainers of the module, I'm
> not sure this would get maintained particularly well otherwise. The dwm
> package itself also currently has no maintainers, so you could consider
> becoming one as well.
> ------------------------------
>
> In nixos/modules/programs/dwm/module.nix
> <https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702125997>:
>
> > @@ -0,0 +1,619 @@
> +{
> +  lib,
> +  config,
> +  pkgs,
> +  ...
> +}:
> +with lib;
>
> ⬇️ Suggested change
>
> -with lib;
>
> This shouldn't be used (esp. in new modules), see #208242
> <https://github.com/NixOS/nixpkgs/issues/208242>
> ------------------------------
>
> In nixos/modules/programs/dwm/module.nix
> <https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702129697>:
>
> > +let
> +  cfg = config.programs.dwm;
> +
> +  file = pkgs.writeText "config.c" (
> +    (import ./file.nix) {
> +      inherit lib;
> +      inherit config;
> +    }
> +  );
> +
> +  appsSubmoduleType = types.listOf (
> +    types.submodule {
> +      options = {
> +        flag = mkOption {
> +          type = types.str;
> +          description = "The flag or argument name";
>
> ⬇️ Suggested change
>
> -          description = "The flag or argument name";
> +          description = "The flag or argument name.";
>
> Nitpick, but unlike meta.description these should be full sentences. Same
> all the other descriptions.
> ------------------------------
>
> In nixos/modules/programs/dwm/module.nix
> <https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702140543>:
>
> > +  dwm = pkgs.dwm.overrideAttrs (oldAttrs: {
> +    # if package source defined use it else use normal source
> +    src = if cfg.package.src != null then cfg.package.src else oldAttrs.src;
> +    /*
> +      if you wish to add your own patch to the module then use the following format to do so.
> +      make sure to remove anything editing the `config.def.h` to ensure that no errors occur
> +      ++ (if <enable-patch> then [ <patch-dir> ] else [])
> +    */
> +    patches =
> +      (oldAttrs.patches or [ ])
> +      ++ cfg.package.patches
> +      ++ (if cfg.patches.gaps.enable then [ ./gaps.diff ] else [ ]);
>
> Never seen something like this in a module (and a quick search
> <https://search.nixos.org/options?channel=25.11&query=patches+%7C%7C+src>
> doesn't bring up anything), I'm not sure this should be included.
>
> A package = lib.mkPackageOption ... option that would then be overridden
> with the postPatch would probably be much better (and much more
> maintainable, just the gaps patch is pretty big and could break with
> updates).
> ------------------------------
>
> In nixos/modules/programs/dwm/module.nix
> <https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702144319>:
>
> > +          argument = "{0}";
> +        }
> +      ];
> +    };
> +
> +    font = {
> +      name = mkOption {
> +        type = types.str;
> +        default = "monospace";
> +        example = "JetbrainsMono NF";
> +      };
> +      size = mkOption {
> +        type = types.int;
> +        default = 10;
> +        example = 12;
> +        description = ''The font size'';
>
> ⬇️ Suggested change
>
> -        description = ''The font size'';
> +        description = "The font size.";
>
> Another nitpick, using '' on a single line looks weird. Same with the file
> /package descriptions and a few other things.
> ------------------------------
>
> In nixos/modules/programs/dwm/module.nix
> <https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702144854>:
>
> > +      example = 16;
> +      description = "snap pixel";
> +    };
> +
> +    appLauncher = {
> +      modifier = mkOption {
> +        type = types.str;
> +        default = "MODKEY";
> +      };
> +      launchKey = mkOption {
> +        type = types.str;
> +        default = "XK_p";
> +      };
> +      appCmd = mkOption {
> +        type = types.str;
> +        default = "dmenu_run";
>
> Is this actually installed anywhere in the module? It might be better to
> omit the default so users set it manually.
> ------------------------------
>
> In nixos/modules/programs/dwm/module.nix
> <https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702145606>:
>
> > +      };
> +    };
> +
> +    terminal = {
> +      modifier = mkOption {
> +        type = types.str;
> +        default = "MODKEY|ShiftMask";
> +      };
> +      launchKey = mkOption {
> +        type = types.str;
> +        default = "XK_Return";
> +      };
> +
> +      appCmd = mkOption {
> +        type = types.str;
> +        default = "st";
>
> Again, doesn't this need to be installed separately?
> ------------------------------
>
> In nixos/modules/programs/dwm/module.nix
> <https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702145942>:
>
> > +      resizehints = mkOption {
> +        type = types.bool;
> +        default = true;
> +        example = false;
> +        description = "1 means respect size hints in tiled resizals";
> +      };
> +      lockfullscreen = mkOption {
> +        type = types.bool;
> +        default = true;
> +        example = false;
> +        description = "1 will force focus on the fullscreen window";
> +      };
>
> Maybe these could be mkEnableOption instead?
> ------------------------------
>
> In nixos/modules/programs/dwm/module.nix
> <https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702146914>:
>
> > +            argument = ''"#222222"'';
> +          }
> +          {
> +            flag = "-nf";
> +            argument = ''"#bbbbbb"'';
> +          }
> +          {
> +            flag = "-sb";
> +            argument = ''"#005577"'';
> +          }
> +          {
> +            flag = "-sf";
> +            argument = ''"#eeeeee"'';
> +          }
> +        ];
> +        example = ''
>
> ⬇️ Suggested change
>
> -        example = ''
> +        example = lib.literalExpression ''
>
> Same with all the others.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/470575#pullrequestreview-3675238873>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/BLDABXAWO27IU2IVWU7MEBD4HMPKFAVCNFSM6AAAAACO62YKWKVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZTMNZVGIZTQOBXGM>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
