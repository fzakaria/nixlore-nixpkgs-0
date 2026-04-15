From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.118.0 -> 0.121.0
Date: Wed, 15 Apr 2026 14:13:24 +0000
Message-ID: <509068.rc3087113705@nixpkgs.nixlore.dev>
In-Reply-To: <509068.patch.25433dd55cb5@nixpkgs.nixlore.dev>
References: <509068@nixpkgs.nixlore.dev> <509068.patch.25433dd55cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509068#discussion_r3087113705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -24,18 +25,23 @@
> [...]
>    };
>  
>    sourceRoot = "${finalAttrs.src.name}/codex-rs";
>  
> -  cargoHash = "sha256-7rexlmc79eUkwcqTa8rN3GFDy1dWs+0h/SUllZqAcpM=";
> +  cargoHash = "sha256-VY97UmTju9p+0rjdHXPaIq7JWTebZCrFzzrxyIjxaOg=";
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

```suggestion
  postPatch = ''
```
otherwise linux users might forget to update that in the future
