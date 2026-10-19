From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Mon, 19 Oct 2026 13:24:05 +0000
Message-ID: <564752.rc4314334316@nixpkgs.nixlore.dev>
In-Reply-To: <564752.rc4175224912@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.rc4175224912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4314334316
X-GitHub-Login: different-error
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

Technically we do not want to autoupdate because the version used by nordvpn may not correspond to the latest versions for `libtelio` and `libdrop`.
