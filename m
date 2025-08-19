From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ante: unstable-2023-12-18 -> 0-unstable-2025-07-12
Date: Tue, 19 Aug 2025 15:09:57 +0000
Message-ID: <434788.rc2285575116@nixpkgs.nixlore.dev>
In-Reply-To: <434788.rc2283179331@nixpkgs.nixlore.dev>
References: <434788@nixpkgs.nixlore.dev> <434788.rc2283179331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434788#discussion_r2285575116
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ante/package.nix b/pkgs/by-name/an/ante/package.nix
> @@ -1,54 +1,70 @@
> [...]
>      libffi
>      libxml2
>      ncurses
>    ];
> +  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # For `sw_vers(1)`.
> +    darwin.DarwinTools
> +  ];

Since the host platform `sw_vers` is technically kinda sorta right here (although the actual `sw_vers` implementation would never produce different results for them) I’ve moved this into the `preCheck`. I should probably revive my patch to put the version in the triple so that we don’t have to do this.
