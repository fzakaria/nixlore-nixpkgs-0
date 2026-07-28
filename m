From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: rename derivation; remove rec; add version; reorganize
Date: Tue, 28 Jul 2026 12:43:24 +0000
Message-ID: <544574.rc3665572943@nixpkgs.nixlore.dev>
In-Reply-To: <544574.patch.d0a8d87dce12@nixpkgs.nixlore.dev>
References: <544574@nixpkgs.nixlore.dev> <544574.patch.d0a8d87dce12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544574#discussion_r3665572943
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
> @@ -57,33 +55,35 @@ buildDotnetModule rec {
> [...]
> -    iconConvTools
> -    copyDesktopItems
> -  ];
> +  # Workaround to prevent buildDotnetModule from overriding assembly versions.
> +  # If this is not done it will break Robust.LoaderApi when connecting to a server!
> +  # I do not believe there is any way in nix (apart from overrideAttrs) to do this
> +  preBuild = ''
> +    export version=""

Can `export` be removed?  I think these are just shell vars.
