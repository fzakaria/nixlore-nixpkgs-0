From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Wed, 31 Dec 2025 05:36:24 +0000
Message-ID: <472353.rc2654837174@nixpkgs.nixlore.dev>
In-Reply-To: <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2654837174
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

This will render as:

> Default: `"bind-addr"`

Instead, you want something like:
```nix
      defaultText = lib.literalExpression "config.services.bore.servers.<name>.bind-addr";
```
Which would also make the note in the description redundant.

I believe you can also do something like:
```suggestion
      defaultText = lib.literalExpression "config.${options.bind-addr}";
```
To more reliably get the same thing.

When you interpolate an option (from `options.*`) into a string, it is stringified as the full option path, complete with any submodule prefixes.
