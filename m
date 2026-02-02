From: "akrantz01" <akrantz01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.3
Date: Mon, 02 Feb 2026 19:31:35 +0000
Message-ID: <485210.rc2755887796@nixpkgs.nixlore.dev>
In-Reply-To: <485210.rc2755753897@nixpkgs.nixlore.dev>
References: <485210@nixpkgs.nixlore.dev> <485210.rc2755753897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485210#discussion_r2755887796
X-GitHub-Login: akrantz01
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

Authenik called it out as a breaking change between versions: https://docs.goauthentik.io/releases/2025.12/#storage-mount-changes.

Does nixpkgs usually handle these types of changes at the package level or NixOS module level?
