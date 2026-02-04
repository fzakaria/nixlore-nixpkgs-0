From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.2.22 -> 1.3.10
Date: Wed, 04 Feb 2026 21:49:40 +0000
Message-ID: <482769.rc2766130463@nixpkgs.nixlore.dev>
In-Reply-To: <482769.patch.5e1b888ad529@nixpkgs.nixlore.dev>
References: <482769@nixpkgs.nixlore.dev> <482769.patch.5e1b888ad529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482769#discussion_r2766130463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -19,43 +25,74 @@
> [...]
> +    # just a wrapper that tries to download the actual binary
> +    ''
> +      substituteInPlace \
> +        packages/wasm/package.json \
> +        --replace-fail "wasm-pack " ${lib.escapeShellArg "${wasm-pack}/bin/wasm-pack "}
> +    ''
> +    # Replace hardcoded ente.io urls if desired
> +    (lib.optionalString (enteMainUrl != null) ''

```suggestion
    + lib.optionalString (enteMainUrl != null) ''
```
