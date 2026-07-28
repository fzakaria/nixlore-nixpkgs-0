From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: rename derivation; remove rec; add version; reorganize
Date: Tue, 28 Jul 2026 12:57:51 +0000
Message-ID: <544574.rc3665669553@nixpkgs.nixlore.dev>
In-Reply-To: <544574.rc3631081292@nixpkgs.nixlore.dev>
References: <544574@nixpkgs.nixlore.dev> <544574.rc3631081292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544574#discussion_r3665669553
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
> @@ -57,33 +55,32 @@ buildDotnetModule rec {
> [...]
> -  ];
> +  # Workaround to prevent buildDotnetModule from overriding assembly versions.
> +  # If this is not done it will break Robust.LoaderApi when connecting to a server!
> +  # I do not believe there is any way in nix (apart from overrideAttrs) to do this
> +  preBuild = ''
> +    export version=""
> +    export versionForDotnet=""
> +  '';

Since its only for one package atm I'd be happy to leave the hack that this currently has and wait for a potential fix to be done whenever another change is needed to the hook so the cost of it can be avoided.

I will also try to split the package into two `buildDotnetModule`'s, though it feels a little too complex to be worth it.
