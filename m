From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 04 Jan 2026 19:59:24 +0000
Message-ID: <472353.rc2659892809@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2654837174@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2654837174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2659892809
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server-options.nix b/nixos/modules/services/networking/bore/server-options.nix
> @@ -0,0 +1,54 @@
> [...]
> +        IP address to bind to, clients must reach this.
> +      '';
> +    };
> +
> +    bind-tunnels = mkOption {
> +      type = str;
> +      default = config.bind-addr;
> +      defaultText = "bind-addr";

No. You'd need to add `options` to the module args instead:
```nix
{
  lib,
  config,
  options,
  ...
}:
```
The `options` attribute you're writing here is declaring options, but the `options` module arg represents the "final" options set.

The declared options only have what you declare, so things like the option's `loc` is only present in the "finalised" option set available via the module args.

Options in the finalised option set also have other useful metadata; it's worth exploring in the repl when you have time.

---

E.g. a declared option:
```nix
nix-repl> lib.mkOption { type = lib.types.str; default = config.bind-addr; defaultText = lib.literalExpression "config.bind-addr"; description = '' IP address w
{
  _type = "option";
  default = "0.0.0.0";
  defaultText = { ... };
  description = "IP address where tunnels will listen on, defaults to value of `services.bore.servers.<name>.bind-addr`. ";
  type = { ... };
}
```
vs a finalised option:
```nix
nix-repl> :a import ./nixos { configuration = {}; }

nix-repl> (with options.services.bore.server; type.getSubOptions loc).bind-tunnels
{
  __toString = «lambda __toString @ /home/matt/nixpkgs/pr/lib/modules.nix:1126:20»;
  _type = "option";
  declarationPositions = [ ... ];
  declarations = [ ... ];
  default = "0.0.0.0";
  defaultText = "bind-addr";
  definitions = [ ... ];
  definitionsWithLocations = [ ... ];
  description = "IP address where tunnels will listen on, defaults to value of `services.bore.servers.<name>.bind-addr`.\n";
  files = [ ... ];
  highestPrio = 1500;
  isDefined = true;
  loc = [ ... ];
  options = [ ... ];
  type = { ... };
  value = "0.0.0.0";
  valueMeta = { ... };
}
```
