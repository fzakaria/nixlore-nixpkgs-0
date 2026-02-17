From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Tue, 17 Feb 2026 14:35:32 +0000
Message-ID: <490062.rc2817363749@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.43580e433137@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.43580e433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2817363749
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -115,6 +119,19 @@ in
> [...]
> +          default = true;
> +        };
> +      virtual.enable =
> +        mkEnableOption "enable the [virtual](https://reaction.ppom.me/plugins/virtual.html) plugin"
> +        // {
> +          default = true;
> +        };
> +    };

IMO it's more correct to express what a plugin is through the module system rather than entirely rely on the freeform type, else we lose out on advantages such as type-checking and merging.

```nix
    plugins = lib.mkOption {
      type =
        with lib.types;
        attrsOf (submodule {
          enable = ...;
          systemd = ...;
        });
      default = { };
      description = "";
    };
```
