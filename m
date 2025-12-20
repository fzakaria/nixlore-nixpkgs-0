From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sat, 20 Dec 2025 23:57:28 +0000
Message-ID: <472353.rc2637444623@nixpkgs.nixlore.dev>
In-Reply-To: <472353.r3601373867@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.r3601373867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637444623
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server/default.nix b/nixos/modules/services/networking/bore/server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      description = "Definition of bore remote proxy servers.";
> +      default = { };
> +    };
> +  };
> +
> +  config =
> +    let
> +      enabledServices = lib.filterAttrs (_: v: v.enable) cfg.servers;

It's common for submodules to have a `name` or `target` option, which defaults to the attrname (`name` module arg):
```nix
# in options.nix
{ name, lib, ... }:
{
  options.name = mkOption {
    default = name;
    defaultText = literalMD "the attribute name";
    # or
    default = "bore-server-${name}";
    defaultText = "bore-server-<name>";
    # etc...
  };
}
```
If you used this pattern, then you could discard the attrNames here and operate on only the attrValues:
```suggestion
      enabledServices = lib.filter (v: v.enable) (lib.attrValues cfg.servers);
```
And further down, you could avoid needing `mapAttrs'` and instead use [`genAttrs'`](https://noogle.dev/f/lib/genAttrs'). Elsewhere, a lot of your `mapAttrsToList (_: )` get simplified to just `map`
