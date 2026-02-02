From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.3
Date: Mon, 02 Feb 2026 18:45:15 +0000
Message-ID: <485210.rc2755753897@nixpkgs.nixlore.dev>
In-Reply-To: <485210.patch.3f0d93e18b24@nixpkgs.nixlore.dev>
References: <485210@nixpkgs.nixlore.dev> <485210.patch.3f0d93e18b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485210#discussion_r2755753897
X-GitHub-Login: dotlambda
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

Is this a backwards-incompatible change?
Maybe we should do

```suggestion
            --replace-fail './data' '/var/lib/authentik/media'
```
