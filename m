From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ante: unstable-2023-12-18 -> 0-unstable-2025-07-12
Date: Mon, 18 Aug 2025 18:49:21 +0000
Message-ID: <434788.rc2283179331@nixpkgs.nixlore.dev>
In-Reply-To: <434788.patch.9ef133613243@nixpkgs.nixlore.dev>
References: <434788@nixpkgs.nixlore.dev> <434788.patch.9ef133613243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434788#discussion_r2283179331
X-GitHub-Login: wolfgangwalther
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

If this is just needed in `preCheck`, can we just link to directly there? This would keep everything that is related to this fix in one place - also easier to remove at once.
