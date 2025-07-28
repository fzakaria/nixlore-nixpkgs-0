From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Mon, 28 Jul 2025 19:02:15 +0000
Message-ID: <428153.rc2237599898@nixpkgs.nixlore.dev>
In-Reply-To: <428153.rc2237395999@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev> <428153.rc2237395999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#discussion_r2237599898
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -58,6 +58,24 @@ let
>        '';
>      });
>  
> +  drupalSettings =
> +    hostName: cfg:

In this case, yes. The `hostName` variable is derived from some flavor of `mapAttrs` that is looping over the `cfg.sites` attributes and using each key as the `hostName`. Since this function is only ever called in those loops, it's sort of purpose-built for that context. 

The alternative would require refactoring the config interface to look sort of like this:

``` nix
services.drupal = {
  enable = true;
  sites."localhost" = {
    hostName = "localhost";
    ...
  };
};
```
... or, doing some kind of hidden variable assignment within the config object itself so `hostName` becomes a part of the config. I'm not aware of a pattern that would do this, but I guess I'm sort of imagining like how HTML form elements have an input type of `hidden` that serves a similar purpose.
