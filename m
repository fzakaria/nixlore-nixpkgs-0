From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.2.22 -> 1.3.10
Date: Wed, 04 Feb 2026 23:42:58 +0000
Message-ID: <482769.rc2766432115@nixpkgs.nixlore.dev>
In-Reply-To: <482769.rc2766130463@nixpkgs.nixlore.dev>
References: <482769@nixpkgs.nixlore.dev> <482769.rc2766130463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482769#discussion_r2766432115
X-GitHub-Login: nicegamer7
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

I see. I think I took this idea from another package... so something like this might be living in nixpkgs somewhere. 

I actually did this because I was under the impression that the double single quote strings are trimmed for excess whitespace, so I thought concatenating them wouldn't work.

Also I saw a `getBin` or `getExecutable` function recently (something along those lines). Should I be using that?
