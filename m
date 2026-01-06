From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow using `security.dhparams` via `sslDhparam = true`
Date: Tue, 06 Jan 2026 13:44:43 +0000
Message-ID: <452972.rc2664976145@nixpkgs.nixlore.dev>
In-Reply-To: <452972.patch.22f3caf7471f@nixpkgs.nixlore.dev>
References: <452972@nixpkgs.nixlore.dev> <452972.patch.22f3caf7471f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452972#discussion_r2664976145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -982,10 +986,10 @@ in
>        };
>  
>        sslDhparam = mkOption {
> -        type = types.nullOr types.path;
> +        type = types.nullOr (types.either types.path types.bool);
>          default = null;

```suggestion
        type = types.either types.path types.bool;
        default = false;
```
