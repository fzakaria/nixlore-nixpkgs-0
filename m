From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Turn Nginx pid directive into a NixOS config option
Date: Sun, 14 Dec 2025 13:41:39 +0000
Message-ID: <470541.rc2617117554@nixpkgs.nixlore.dev>
In-Reply-To: <470541.patch.a6a395100d37@nixpkgs.nixlore.dev>
References: <470541@nixpkgs.nixlore.dev> <470541.patch.a6a395100d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470541#discussion_r2617117554
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -805,6 +807,14 @@ in
>          '';
>        };
>  
> +      pid = mkOption {
> +        default = "/run/nginx/nginx.pid";
> +        type = types.str;

```suggestion
        type = types.path;
```

`lib.types.path` is not `builtins.isPath`. You can test with `lib.types.path.check`.
