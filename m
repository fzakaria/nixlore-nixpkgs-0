From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 00:04:35 +0000
Message-ID: <472353.rc2637446819@nixpkgs.nixlore.dev>
In-Reply-To: <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637446819
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/bore.nix b/nixos/modules/services/networking/bore/bore.nix
> @@ -0,0 +1,71 @@
> [...]
> +  config =
> +    let
> +      getEnabled = lib.filterAttrs (_: value: value.enable);
> +      extractLocalAddrs =
> +        servers:
> +        (lib.mapAttrsToList (
> +          _: value: with value; "${local-host}:${builtins.toString local-port}"
> +        ) servers);

Can be simplified by assigning a partially-applied function instead of creating a new function that passes down its argument.

Also, `toString` is available in scope without explicitly using `builtins`.

```suggestion
      extractLocalAddrs = lib.mapAttrsToList (
        _: value: with value; "${local-host}:${toString local-port}"
      );
```
