From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Wed, 31 Dec 2025 05:27:06 +0000
Message-ID: <472353.rc2654827744@nixpkgs.nixlore.dev>
In-Reply-To: <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2654827744
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/bore.nix b/nixos/modules/services/networking/bore/bore.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +          bindAddrs = map (v: v.bind-addr) (getEnabled cfg.server);
> +
> +          findDuplicates =
> +            list:
> +            lib.mapAttrsToList (_: x: builtins.elemAt x 0) (
> +              lib.filterAttrs (_: x: (builtins.length x) > 1) (builtins.groupBy toString list)
> +            );

Personally I find this easier to read as a pipe:


```suggestion
          findDuplicates = list: lib.pipe list [
            (builtins.groupBy toString)
            (builtins.mapAttrs (_: builtins.length))
            (lib.filterAttrs (_: len: len > 1))
            builtins.attrNames
          ];
```
