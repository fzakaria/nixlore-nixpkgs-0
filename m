From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Wed, 14 Oct 2026 08:20:33 +0000
Message-ID: <569770.rc4268392772@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4268392772
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +        lib.makeLibraryPath [ wayland ]
> +      } \\"}
> +      --set OPENCODE_DISABLE_AUTOUPDATE true
> +
> +    ln -s opencode $out/bin/opencode2
> +
> +    install -Dm644 cli.json $out/share/cli.json
> +    ln -s cli.json $out/share/config.json

`cli.json` and `config.json` are not the same schema files. `config.json` is for `opencode.json` which configures general opencode parameters (`opencode` CLI and `opencode-desktop`). `cli.json` is for `cli.json` and configures the CLI only.

I found the files:
- `cli.json` is built with `bun --bun ./script/schema.ts cli.json` in `packages/cli`
- `config.json` is static in `packages/console/app/public/config.json`
- `theme.json` is also static in `packages/web/public/theme.json`
