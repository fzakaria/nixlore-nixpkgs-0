From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:44:19 +0000
Message-ID: <564752.rc4175224912@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175224912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -51,13 +56,55 @@ buildGoModule (finalAttrs: {
> [...]
> +  ];
> +
> +  # exposed for debugging/rebuilding either lib on its own (e.g. `nix build
> +  # .#nordvpn.cli.libtelio`), and so `nix-update` can bump them independently
> +  # when a new nordvpn-linux release needs newer versions of either.
> +  passthru = {
> +    inherit libtelio libdrop;
> +  };

Can go away with proper packages, do not need a comment and passthru goes straight before meta.
