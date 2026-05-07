From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: use nodejs_24
Date: Thu, 07 May 2026 23:37:14 +0000
Message-ID: <517850.rc3205275691@nixpkgs.nixlore.dev>
In-Reply-To: <517850.patch.e06730ef1e98@nixpkgs.nixlore.dev>
References: <517850@nixpkgs.nixlore.dev> <517850.patch.e06730ef1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517850#discussion_r3205275691
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -525,7 +525,7 @@ in
>        environment = env;
>  
>        path = with pkgs; [
> -        nodejs_20
> +        nodejs_24

We could pass this in the derivation, so the module is always up to date:

```nix
# pkgs/by-name/pe/peertube/package.nix
  passthru.nodejs = nodejs_24; # used in module
```

```suggestion
        cfg.package.nodejs
```
