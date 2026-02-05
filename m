From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.3
Date: Thu, 05 Feb 2026 08:06:50 +0000
Message-ID: <485210.rc2767639419@nixpkgs.nixlore.dev>
In-Reply-To: <485210.rc2755753897@nixpkgs.nixlore.dev>
References: <485210@nixpkgs.nixlore.dev> <485210.rc2755753897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485210#discussion_r2767639419
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -324,18 +281,29 @@ let
> [...]
>          postPatch = ''
> -          rm lifecycle/system_migrations/tenant_files.py
>            substituteInPlace authentik/root/settings.py \
>              --replace-fail 'Path(__file__).absolute().parent.parent.parent' "Path(\"$out\")"
>            substituteInPlace authentik/lib/default.yml \
>              --replace-fail '/blueprints' "$out/blueprints" \
> -            --replace-fail './media' '/var/lib/authentik/media'
> +            --replace-fail './data' '/var/lib/authentik/data'

Using `--replace-fail './data' '/var/lib/authentik'` would be a compatible change, as the default `media` directory is `./data/media`, so `/var/lib/authentik/media` would still be the default.

But I'm also in favor of removing the patch, since this kind of modification is very error-prone. 

A prime example is that the `./data` default is currently hardcoded in three places ([1](https://github.com/goauthentik/authentik/blob/version/2025.12.3/authentik/admin/files/backends/file.py#L37) [2](https://github.com/goauthentik/authentik/blob/version/2025.12.3/authentik/lib/default.yml#L155) [3](https://github.com/goauthentik/authentik/blob/version/2025.12.3/internal/web/static.go#L125)), so two patches would currently be missing.

And this could change with every new update again.
