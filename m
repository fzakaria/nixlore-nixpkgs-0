From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: escape ini values
Date: Sat, 11 Jul 2026 17:52:37 +0000
Message-ID: <516530.rc3564736741@nixpkgs.nixlore.dev>
In-Reply-To: <516530.rc3564720809@nixpkgs.nixlore.dev>
References: <516530@nixpkgs.nixlore.dev> <516530.rc3564720809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516530#discussion_r3564736741
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -18,6 +18,15 @@ let
> [...]
> +      # Escape according to https://www.php.net/manual/en/function.parse-ini-file.php
> +      # Not escaping `$` since users might want to use that to interpolate environment variables.
> +      # Additionally, php-fpm applies post-processing to env values that start with `$` and replaces
> +      # them with the respective env variable, with no way to escape: https://github.com/php/php-src/blob/631c366f9f58c8ba4078a48d1f56187cfbf8e549/sapi/fpm/fpm/fpm_env.c#L171-L180
> +      # In all platforms except for Windows, PHP_EOL is the line feed `\n` character,
> +      # which we use here as an escape value since php-fpm parses the config line-by-line.
> +      # See https://github.com/NixOS/nixpkgs/pull/516530#issuecomment-4878738511 for more information.
> +      ''"${replaceString "\n" ''" PHP_EOL "'' (escape [ "\"" "\\" ] value)}"''

The line you quoted (29) already starts with a `"` (third non-whitespace char).
And there is a test for the linebreak already (it doesn't look for `PHP_EOL`, but rather that PHP parses the value correctly).

TL;DR: Let me know if there's something I missed, but afaik we already handle this correctly.
