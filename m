From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: automated login using Setup Keys file
Date: Fri, 03 Oct 2025 11:47:45 +0000
Message-ID: <444291.rc2401624179@nixpkgs.nixlore.dev>
In-Reply-To: <444291.rc2401588351@nixpkgs.nixlore.dev>
References: <444291@nixpkgs.nixlore.dev> <444291.rc2401588351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444291#discussion_r2401624179
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -645,6 +668,77 @@ in
> [...]
> +
> +                if print_status | grep --quiet 'NeedsLogin' ; then
> +                  echo "Using Setup Key File with key: $(cut -b1-8 <"$keyFile")" >&2
> +                  "$nb" up --setup-key-file="$keyFile"
> +                fi
> +              }
> +
> +              main "$@"

this is something I do by default with all of the bash longer than ~10 lines:
- to have a clear entrypoint (where things start actually happening)
- allow using locals in the entrypoint
- allow for some form of code organization

I can drop it if you want to
