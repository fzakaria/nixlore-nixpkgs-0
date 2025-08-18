From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ante: unstable-2023-12-18 -> 0-unstable-2025-07-12
Date: Mon, 18 Aug 2025 19:44:54 +0000
Message-ID: <434788.rc2283296450@nixpkgs.nixlore.dev>
In-Reply-To: <434788.rc2283179331@nixpkgs.nixlore.dev>
References: <434788@nixpkgs.nixlore.dev> <434788.rc2283179331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434788#discussion_r2283296450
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

It would need to use `buildPackages`. People always forget to. Direct interpolations are kind of a footgun for that reason.

Edit: Well actually in this case it wouldn’t because of being used in a check phase, but in general people always get this wrong.
