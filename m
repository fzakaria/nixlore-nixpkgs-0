From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ulfius: fix dependencies propagation.
Date: Thu, 08 Jan 2026 18:00:52 +0000
Message-ID: <478129.rc2673340677@nixpkgs.nixlore.dev>
In-Reply-To: <478129.patch.683c8abee8d7@nixpkgs.nixlore.dev>
References: <478129@nixpkgs.nixlore.dev> <478129.patch.683c8abee8d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478129#discussion_r2673340677
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ulfius/package.nix b/pkgs/by-name/ul/ulfius/package.nix
> @@ -29,14 +40,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  propagatedBuildInputs = [
>      libmicrohttpd
>      orcania
> -    yder
> -    zlib
> +  ]
> +  ++ lib.optional withJson jansson
> +  ++ lib.optional withCurl curl

```suggestion
  ++ lib.optionals withCurl [ curl ]
```
