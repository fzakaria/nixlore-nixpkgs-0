From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zcfan: init
Date: Sun, 19 Oct 2025 14:38:34 +0000
Message-ID: <433230.rc2443343461@nixpkgs.nixlore.dev>
In-Reply-To: <433230.rc2281453748@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev> <433230.rc2281453748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230#discussion_r2443343461
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/zcfan.nix b/nixos/modules/services/hardware/zcfan.nix
> @@ -0,0 +1,59 @@
> [...]
> +        description = ''
> +          Optional lines added verbatim to the configuration file.
> +          Before changing this, read the {manpage}`zcfan(1)`
> +          and project's readme at
> +          https://github.com/cdown/zcfan/tree/master?tab=readme-ov-file#usage
> +        '';
> +      };
> +    };

The config format looks relatively easy and doesn't allow for a lot of options: https://github.com/cdown/zcfan/blob/master/zcfan.c#L313-L320.

I think it's probably okay to just leave it without any extra config option, since there's so few options.

How about
```nix
      settings = lib.mkOption {
        type = with lib.types; attrsOf (oneOf [ int str ]);
        default = { };
        description = ''
          Optional key-value options for the configuration file.
          Before changing this, read the {manpage}`zcfan(1)`
          and project's readme at
          <https://github.com/cdown/zcfan/tree/master?tab=readme-ov-file#usage>
        '';
      };
```
and then
```nix
environment.etc."zcfan.conf".text =
  lib.concatMapStringsSep "\n" ({ name, value }: "${name} ${toString value}") (lib.attrsToList cfg.settings);
```
